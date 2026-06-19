import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final nameControllerProvider = Provider.autoDispose<TextEditingController>((
  ref,
) {
  final conroller = TextEditingController();
  ref.onDispose(() {
    conroller.dispose();
  });
  return conroller;
});
final emailControllerProvider = Provider.autoDispose<TextEditingController>((
  ref,
) {
  final conroller = TextEditingController();
  ref.onDispose(() {
    conroller.dispose();
  });
  return conroller;
});
final phoneControllerProvider = Provider.autoDispose<TextEditingController>((
  ref,
) {
  final conroller = TextEditingController();
  ref.onDispose(() {
    conroller.dispose();
  });
  return conroller;
});
final passwordControllerProvider = Provider.autoDispose<TextEditingController>((
  ref,
) {
  final conroller = TextEditingController();
  ref.onDispose(() {
    conroller.dispose();
  });
  return conroller;
});
final confirmPassswordControllerProvider =
    Provider.autoDispose<TextEditingController>((ref) {
      final conroller = TextEditingController();
      ref.onDispose(() {
        conroller.dispose();
      });
      return conroller;
    });
