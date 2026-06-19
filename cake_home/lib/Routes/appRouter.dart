import 'package:cake_home/Features/Authentication/Login/Presentation/View/login.dart';
import 'package:cake_home/Features/Authentication/Signup/Presentation/View/signup.dart';
import 'package:cake_home/Features/Cart/Presentation/View/cart.dart';
import 'package:cake_home/Features/Checkout/Presentation/View/checkout.dart';
import 'package:cake_home/Features/Home/Presentation/View/home.dart';
import 'package:cake_home/Features/Payment/View/payment.dart';
import 'package:cake_home/Features/Review/Presentation/View/review.dart';
import 'package:cake_home/splashScreen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  final GoRouter appRouter = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const Animationscreen()),
      // Define your routes here
      GoRoute(path: '/homePage', builder: (context, state) => HomePage()),
      GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
      GoRoute(path: '/signup', builder: (context, state) => SignupScreen()),
      GoRoute(path: '/cart', builder: (context, state) => Cart()),
      GoRoute(path: '/checkout', builder: (context, state) => CheckoutPage()),
      GoRoute(path: '/review', builder: (context, state) => ReviewPage()),
      GoRoute(
        path: '/payment',
        builder: (context, state) => PaymentSuccessPage(),
      ),
    ],
  );
}
