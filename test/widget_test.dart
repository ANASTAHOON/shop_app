import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shopp_app/main.dart'; // تم تعديل الاستيراد حسب اسم التطبيق

void main() {
  testWidgets('تحقق من التنقل إلى شاشة إنشاء الحساب عند الضغط على Sign Up', (WidgetTester tester) async {
    // بناء التطبيق وتشغيل إطار.
    await tester.pumpWidget(const ShopSmartApp());

    // التحقق من أن نص "ShopSmart" موجود.
    expect(find.text('ShopSmart'), findsOneWidget);

    // الضغط على زر "Sign Up" وانتظار التنقل.
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    // التحقق من أن شاشة CreateAccountScreen تظهر (بناءً على نص "Create Account").
    expect(find.text('Create Account'), findsOneWidget);
  });
}