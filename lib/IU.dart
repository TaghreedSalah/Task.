import 'package:taghreed/User.dart';

abstract class IUserService {
  User getUserData();
}

class MockUserService implements IUserService {
  @override
  User getUserData() {
    return User(
      name: "تغريد صلاح سالم القرموشي",
      jobTitle: "مطور تطبيقات Flutter",
      email: "TM__277@outlook.com",
      phone: "779709553",
      skills: ["Flutter", "Dart", "Firebase", "Git", "UI/UX Design"],
      education: [
        "بكالوريوس في تقنية معلومات  - جامعة سيئون 2026",
        "دخلت دورة تطبيقات الموبايل للاستاذ : مختار غالب",
      ],
      experience: ["ساكتسب خبرات في تطوير واجهات أمامية وخلفية في شركة ابل"],
    );
  }
}
