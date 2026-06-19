from decimal import Decimal
import logging
import django
import requests
from django.shortcuts import render
import uuid
import base64
import json
from rest_framework.views import Response
from django.db import transaction
from rest_framework.permissions import IsAuthenticated
from rest_framework.views import APIView
from rest_framework import status
from .serializer import ProductionSerializer,MainCategorySerializer,OrderSerializer,UserAddressSerializer
from .models import ProductionBanner,MainCategory,Order,OrderItem,Product
from django.db.models import Prefetch
# Create your views here.
logger = logging.getLogger(__name__)

class BannerView(APIView):
    def post(self,request):
        serializer=ProductionSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response({'msg':'create successfully'})
        else:
            return Response({'msg':'There is problem '})
        
    def get(self,request):
        banner=ProductionBanner.objects.all().filter(is_active=True)
        banner_serializer=ProductionSerializer(banner,many=True,context={'request':request})
        return Response(banner_serializer.data)
    
    #>>>>>>>>>>> categoryView <<<<<<<<<<<<<<<<<<<
class CategoryView(APIView):
    def post(self,request):
        serializer=MainCategorySerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response({'success':'database created successfully'})
        return Response({'error':'there is problem'})
    
    # >>>>>>>>>>>>>>category items with nested serializer <<<<<<<<<<<<<<<<<<<<
    def get(self,request):
        #reverse relation with prefetch_related 
        data=MainCategory.objects.prefetch_related(
            Prefetch('subcategories__subimages'),
            Prefetch('subcategories__products__variants'),
            Prefetch('subcategories__products__reviews')
                                                   )
        serializer_data=MainCategorySerializer(data,many=True,context={'request':request})#passing context
        return Response(serializer_data.data)
    
# >>>>>>>>>>>>>> Payment verification and order creation <<<<<<<<<<<<<<<<<<<<
# url to verify payment status in development environment
ESEWA_STATUS_URL_DEV ="https://rc-epay.esewa.com.np/api/epay/transaction/status/"
class CreateOrderView(APIView):
      permission_classes = [IsAuthenticated]
      def post(self, request):
        user = request.user
        try:
#getting list items from the request
            items = request.data.get('items', [])
            if not items:
                return Response(
                    {
                        'success': False,
                        'message': 'No order items provided'
                    },
                    status=status.HTTP_400_BAD_REQUEST
                )
            orders = Order.objects.filter(user=user, status='PENDING').first()
            if orders is None:
                            # create empty order first
                            orders = Order.objects.create(
                            user=user,
                            total_amount=0
            )
                            # delete if exist
            orders.items.all().delete()
#creating order with total amount 0.00 first and then updating it after creating order items
            total_amount = Decimal('0.00')           
            # create order items
            for item in items:
                # fetch product details to calculate subtotal and get product name and image
                product = Product.objects.get(id=item.get('productId'))
                product_name = product.title
                quantity = int(item.get('quantity', 1))
                amount = Decimal(str(item.get('price')))
                subtotal = amount * quantity
                images = product.images
        #storing subtotal in total amount variable and then updating it in order model after creating all order items
                total_amount += subtotal
                OrderItem.objects.create(
                    order=orders,
                    product_name=product_name,
                    quantity=quantity,
                    amount=amount,
                    image=images
                )
            # update final total
            orders.total_amount = total_amount
            orders.save()
# update in serializer and return response
            serializer = OrderSerializer(orders, context={'request': request})
            return Response(
                {
                    'success': True,
                    'order': serializer.data
                },
                status=status.HTTP_201_CREATED
            )
        except Exception as e:
            return Response(
                {
                    'success': False,
                    'error': str(e)
                },
                status=status.HTTP_400_BAD_REQUEST
            )
        # updating user Address 
class CreateUserAddressView(APIView):
     permission_classes = [IsAuthenticated]
     def post(self,request):
          user = request.user
          try:
              serializer = UserAddressSerializer(data=request.data)
              if serializer.is_valid():
                  address = serializer.save(user=user)
                  return Response(
                      {
                          'success': True,
                          'address': UserAddressSerializer(address).data
                      },
                      status=status.HTTP_201_CREATED
                  )
              return Response(
                  {
                      'success': False,
                      'error': serializer.errors
                  },
                  status=status.HTTP_400_BAD_REQUEST
              )
          except Exception as e:
              return Response(
                  {
                      'success': False,
                      'error': str(e)
                  },
                  status=status.HTTP_400_BAD_REQUEST
              )

def verify_esewa_transaction(
    transaction_code: str,
    amount: Decimal,
) -> bool:
    payload = {
        "amt": str(amount),
        "rid": transaction_code,
        "pid": "EPAYTEST",
        "scd": "EPAYTEST",
    }
    try:
        response = requests.post(
            ESEWA_STATUS_URL_DEV,
            data=payload,
            timeout=15,
        )
        if response.status_code != 200:
            logger.error(
                f"eSewa verification failed "
                f"with status: {response.status_code}"
            )
            return False
        try:
            data = response.json()
        except ValueError:
            logger.error(
                "Invalid JSON response from eSewa"
            )
            return False
        payment_status = data.get("status")
        return payment_status == "COMPLETE"
    except requests.Timeout:
        logger.error(
            "eSewa verification timeout"
        )
    except requests.RequestException as e:
        logger.error(
            f"eSewa request error: {str(e)}"
        )
    except Exception as e:
        logger.exception(
            f"Unexpected verification error: {str(e)}"
        )
    return False
# >>>>>>>>>>>>> esewa success callback view <<<<<<<<<<<<<<<<<<<<
class EsewaSuccessView(APIView):
    @transaction.atomic
    def get(self, request):
        base64_data = request.GET.get('data')
        if not base64_data:
            return Response(
                {
                    'success': False,
                    'error': 'Missing data parameter'
                },
                status=status.HTTP_400_BAD_REQUEST
            )
        try:
            # Decode response
            decoded = base64.b64decode(base64_data).decode('utf-8')
            payment_info = json.loads(decoded)
            transaction_code = payment_info.get('transaction_code')
            amount = Decimal(
                payment_info.get('total_amount', '0')
            )
            reference_id = (
                payment_info.get('reference_id')
                or payment_info.get('order_id')
            )
            payment = Order.objects.get(
                order_id=reference_id
            )
            # Prevent duplicate processing
            if payment.status == 'COMPLETED':
                return Response({
                    'success': True,
                    'message': 'Payment already verified'
                })
            # Validate amount
            if payment.amount != amount:
                payment.status = 'FAILED'
                payment.save()
                return Response(
                    {
                        'success': False,
                        'error': 'Amount mismatch'
                    },
                    status=status.HTTP_400_BAD_REQUEST
                )
            # Verify transaction with eSewa
            verified = verify_esewa_transaction(
                transaction_code,
                amount
            )
            if not verified:
                payment.status = 'FAILED'
                payment.save()
                return Response(
                    {
                        'success': False,
                        'message': 'Payment verification failed'
                    },
                    status=status.HTTP_400_BAD_REQUEST
                )
            # Mark payment success
            payment.transaction_code = transaction_code
            payment.status = 'COMPLETED'
            payment.save()
            return Response({
                'success': True,
                'message': 'Payment verified successfully',
                'order_id': reference_id,
                'transaction_code': transaction_code,
            })
        except Order.DoesNotExist:
            return Response(
                {
                    'success': False,
                    'error': 'Payment record not found'
                },
                status=status.HTTP_404_NOT_FOUND
            )
        
        except Exception as e:
            logger.exception(f"Unexpected error: {str(e)}")
            return Response(
                {
                    'success': False,
                    'error': str(e)
                },
                status=status.HTTP_400_BAD_REQUEST
            )
        # >>>>>>>>>> esewa failure callback view <<<<<<<<<<<<<<<<<<<<
class EsewaFailureView(APIView):
    def get(self, request):
        base64_data = request.GET.get('data')
        try:
            if base64_data:
                decoded = base64.b64decode(base64_data).decode('utf-8')
                info = json.loads(decoded)
                reference_id = info.get('reference_id')
                if reference_id:
                    Order.objects.filter(order_id=reference_id).update(status='FAILED')
        except:
            pass
        return Response({
            "success": False,
            "message": "Payment failed or cancelled by user"
        })
class paymentVerificationView(APIView):
    permission_classes = [IsAuthenticated]
    def post(self,request):
        user = request.user
        encoded_data =request.data.get('data')
        if not encoded_data:
            return Response({'success':False,'error':'Missing data parameter'},status=status.HTTP_400_BAD_REQUEST)
        try:
            decoded =base64.b64decode(encoded_data).decode()
            payment_info = json.loads(decoded)
            transaction_code = payment_info.get('transaction_code')
            cost = Decimal(payment_info.info.get('total_amount','0'))
            order_id =  (
                payment_info.get('reference_id')
                or payment_info.get('order_id')
            )
            payment = Order.objects.get(order_id=order_id, user=user)
            verified = verify_esewa_transaction(transaction_code,cost)
            if not verified:
                payment.status = 'FAILED'
                payment.save()
                return Response({'success':False,'message':'Payment verification failed'},status=status.HTTP_400_BAD_REQUEST)
            payment.transaction_code = transaction_code
            payment.status = 'COMPLETED'
            payment.save()
            return Response({'success':True,'message':'Payment verified successfully','order_id':order_id,'transaction_code':transaction_code})
        except Order.DoesNotExist:
            return Response({'success':False,'error':'Payment record not found'},status=status.HTTP_404_NOT_FOUND) 
        except Exception as e:
            logger.exception(f"Unexpected error: {str(e)}")
            return Response({'success':False,'error':str(e)},status=status.HTTP_400_BAD_REQUEST)
