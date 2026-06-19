import 'package:esewa_flutter/esewa_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class EsewaPaymentButton extends ConsumerWidget {
  final double amount;
  final String uuid;
  const EsewaPaymentButton({
    required this.amount,
    required this.uuid,
    super.key,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return EsewaPayButton(
      paymentConfig: ESewaConfig.dev(
        amount: amount,
        transactionUuid: uuid,
        successUrl: 'https://yourapi.com/success',
        failureUrl: 'https://yourapi.com/failure',
        secretKey: '8gBm/:&EnhH.1/q',
      ),

      onSuccess: (resp) async {
        context.push('/payment');
        /*
        final verified = await ref
            .read(
              paymentControllerProvider
                  .notifier,
            )
            .verifyPayment(resp.data);

        if (!context.mounted) return;

        if (verified) {

          ScaffoldMessenger.of(context)
              .showSnackBar(
            const SnackBar(
              content:
                  Text('Payment Success'),
            ),
          );

        } else {

          ScaffoldMessenger.of(context)
              .showSnackBar(
            const SnackBar(
              content:
                  Text('Verification Failed'),
            ),
          );
        }
        */
      },

      onFailure: (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      },
    );
  }
}
