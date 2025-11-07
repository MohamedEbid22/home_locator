import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/view/widget/Properties/CircleIconButton.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactButtons extends StatelessWidget {
  final String whatsappmassage;

  const ContactButtons({super.key, required this.whatsappmassage});

  // رقم التليفون بصيغته الأصلية للمكالمات
  final String phoneNumber = '+201080037830';

  // رقم الواتساب بصيغة دولية بدون + أو مسافات
  final String whatsappNumber = '201080037830';

  // 📞 دالة المكالمة
  Future<void> _makePhoneCall() async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('❌ لا يمكن إجراء المكالمة');
    }
  }

  // 💬 دالة فتح واتساب
  Future<void> _openWhatsApp() async {
    final message = Uri.encodeComponent(whatsappmassage);

    // نحاول أولًا فتح التطبيق مباشرة
    final whatsappUri = Uri.parse(
      'whatsapp://send?phone=$whatsappNumber&text=$message',
    );

    // في حالة فشلها، نفتح رابط الواتساب ويب
    final webUri = Uri.parse('https://wa.me/$whatsappNumber?text=$message');

    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } else if (await canLaunchUrl(webUri)) {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('❌ لم يتم العثور على تطبيق واتساب أو لم يمكن فتح الرابط');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // زر الاتصال
        CircleIconButton(
          child: Icon(Icons.phone, size: 18.sp, color: AppColors.primaryColor),
          bg: AppColors.primaryColor.withOpacity(0.1),
          onTap: _makePhoneCall,
        ),
        SizedBox(width: 10.w),

        // زر الواتساب
        CircleIconButton(
          child: FaIcon(
            FontAwesomeIcons.whatsapp,
            size: 18.sp,
            color: AppColors.forSale,
          ),
          bg: AppColors.forSale.withOpacity(0.1),
          onTap: _openWhatsApp,
        ),
      ],
    );
  }
}
