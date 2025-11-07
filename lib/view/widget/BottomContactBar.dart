import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class BottomContactBar extends StatelessWidget {
  final String? phone; // رقم تليفون الوكيل
  final String? whatsapp; // رقم واتساب بصيغة دولية بدون +
  final Color? primary; // لون أساسي (اختياري)
  final Color? accent; // لون ثانوي (اختياري)
  final String? whatsappMessage; // رسالة واتساب مسبقة

  const BottomContactBar({
    super.key,
    this.phone,
    this.whatsapp,
    this.primary,
    this.accent,
    this.whatsappMessage,
  });

  // 📞 دالة المكالمة
  Future<void> _call(String number) async {
    final uri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('❌ لا يمكن فتح تطبيق الهاتف');
    }
  }

  // 💬 دالة الواتساب
  Future<void> _openWhatsApp(String number) async {
    final message =
        whatsappMessage != null ? Uri.encodeComponent(whatsappMessage!) : '';

    // نحاول أولًا فتح تطبيق واتساب مباشرة
    final whatsappUri = Uri.parse(
      'whatsapp://send?phone=$number&text=$message',
    );

    // في حالة فشلها، نفتح واتساب ويب كخطة بديلة
    final webUri = Uri.parse('https://wa.me/$number?text=$message');

    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } else if (await canLaunchUrl(webUri)) {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('❌ لم يتم العثور على تطبيق واتساب أو الرابط غير صالح');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = primary ?? theme.colorScheme.primary;
    final secondaryColor = accent ?? theme.colorScheme.tertiary;

    final canCall = (phone != null && phone!.trim().isNotEmpty);
    final canWhatsApp = (whatsapp != null && whatsapp!.trim().isNotEmpty);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(5.w, 0, 5.w, 1.h),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface.withOpacity(0.9),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: theme.colorScheme.outlineVariant.withOpacity(0.4),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                theme.colorScheme.surface.withOpacity(0.95),
                theme.colorScheme.surfaceVariant.withOpacity(0.70),
              ],
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isTight = constraints.maxWidth < 340.w;
              return Row(
                children: [
                  // العنوان الجانبي
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 36.h,
                          width: 36.h,
                          decoration: BoxDecoration(
                            color: primaryColor.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.headset_mic_rounded,
                            size: 18.sp,
                            color: primaryColor,
                            semanticLabel: 'الدعم والمبيعات',
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Flexible(
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: theme.colorScheme.onSurface,
                              ),
                              children: [
                                const TextSpan(text: 'Contact us'),
                                TextSpan(
                                  text: '  now',
                                  style: TextStyle(
                                    color: secondaryColor,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(width: 10.w),

                  // الأزرار
                  if (!isTight) const Spacer(),
                  Wrap(
                    spacing: 10.w,
                    runSpacing: 8.h,
                    children: [
                      _ActionButton(
                        onPressed: canCall ? () => _call(phone!) : null,
                        bg: primaryColor.withOpacity(0.12),
                        fg: primaryColor,
                        icon: Icons.call_rounded,
                        label: 'Call',
                      ),
                      _ActionButton(
                        onPressed:
                            canWhatsApp ? () => _openWhatsApp(whatsapp!) : null,
                        bg: secondaryColor.withOpacity(0.12),
                        fg: secondaryColor,
                        iconWidget: FaIcon(
                          FontAwesomeIcons.whatsapp,
                          size: 16.sp,
                        ),
                        label: 'Chat',
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color bg;
  final Color fg;
  final IconData? icon;
  final Widget? iconWidget;
  final String label;

  const _ActionButton({
    required this.onPressed,
    required this.bg,
    required this.fg,
    this.icon,
    this.iconWidget,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: iconWidget ?? Icon(icon, size: 16.sp),
      label: Text(
        label,
        style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
      ),
      style: ElevatedButton.styleFrom(
        elevation: 0,
        disabledBackgroundColor: bg.withOpacity(0.4),
        disabledForegroundColor: fg.withOpacity(0.5),
        backgroundColor: bg,
        foregroundColor: fg,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28.r),
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
