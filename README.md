#  مطبخ ليبيا - Libyan Kitchen Application



تطبيق موبايل متكامل ومحترف تم بناؤه باستخدام إطار العمل **Flutter**، مصمم خصيصاً لاستعراض الوصفات والتصنيفات بطريقة تفاعلية وعصرية.

### المطور والمالك للمشروع (Developer Profile)
* **تطوير وتصميم:** المهندسة هبة أحمد طنيش
* **المسمى الوظيفي:** Senior Flutter Developer
* **تواصل مهني (LinkedIn):** [https://www.linkedin.com/in/heba-tanish-45069a104/](https://www.linkedin.com/in/heba-tanish-45069a104/)
* **البريد الإلكتروني:** [heba.ahmed.t@gmail.com](mailto:heba.ahmed.t@gmail.com)

###  الهدف من المشروع (Project Purpose & Reusability)
تم تصميم وتطوير هذا المشروع من قبل **المهندسة هبة أحمد** ليكون بمثابة **بنية أساسية (Production-Ready Base Template)** يمكن إعادة استخدامها وتوسيعها لبناء أي تطبيق طبخ، وصفات، أو توصيل أطعمة بمستوى عالمي.
المشروع ليس مجرد واجهات تجريبية، بل هو هيكل برمي متكامل يعتمد على أحدث معايير هندسة البرمجيات، مما يختصر أكثر من 70% من وقت بناء أي تطبيق مشابه.

###  الهندسة البرمجية والمعمارية (Architecture & State Management)
لضمان سهولة التوسع (Scalability)، وقابلية فحص الكود (Testability)، وفصل المهام التام (Separation of Concerns)، تم بناء التطبيق باتباع:
* **Clean Architecture (المعمارية النظيفة):** تم تقسيم المشروع إلى طبقات مستقلة تماماً (Data, Domain, Presentation). هذا الفصل يضمن لك القدرة على تغيير مصدر البيانات (من قاعدة بيانات محلية إلى Rest API/Firebase) عبر تغيير سطر كود واحد في طبقة الـ Repository دون تعديل سطر واحد في الواجهات.
* **Riverpod (إدارة الحالة):** الاعتماد الكامل على Riverpod لإدارة حالة التطبيق بشكل آمن، تفاعلي، وسريع جداً، خصوصاً في ميزات التصفية الفورية وعجلة الحظ ونظام المفضلة.
* **Dynamic Localization (التوطين والتعريب):** دعم كامل ولحظي للغتين العربية والإنجليزية باستخدام ملفات `ARB` المتوافقة مع معايير Flutter الرسمية.
* **Dynamic Theme (نظام الثيمات):** دعم كامل للـ Dark Mode والـ Light Mode بشكل انسيابي يتوافق مع إعدادات نظام الهاتف.

###  المميزات البرمجية الجاهزة في المشروع (Key Features)
1. **Smart Search Widget:** خانة بحث ذكية وتفاعلية مدمجة داخل الـ `HomePage` تبحث لحظياً وفي أجزاء من الثانية داخل (العناوين، الوصف، والمكونات) مع تحويل واجهة المستخدم ديناميكياً.
2. **Fortune Wheel (عجلة الحظ):** نظام تفاعلي ممتع لاقتراح وجبة عشوائية للمستخدم لحل مشكلة "حيرة الطبخ اليومية" مع حركات Animation متناسقة واعتماد كامل على الـ State Management.
3. **Local Data Caching:** هيكل مهيأ بالكامل لإدارة الكاش والمفضلة محلياً وحفظ رغبات المستخدم باستخدام `SharedPreferences` وإدارة الحالة بـ `Riverpod`.
4. **Clean UI/UX:** واجهات نظيفة وعصرية متوافقة مع إرشادات Material Design 3، مع أيقونة تطبيق دائرية احترافية ملائمة لأنظمة أندرويد وآي فون الحديثة.

---


A complete and professional mobile application built using the **Flutter** framework, specifically designed to browse recipes and food categories in an interactive and modern way.

###  Developer Profile
* **Developed By:** Eng. Heba Ahmed Tanish
* **Job Title:** Senior Flutter Developer
* **Professional Network (LinkedIn):** [https://www.linkedin.com/in/heba-tanish-45069a104/](https://www.linkedin.com/in/heba-tanish-45069a104/)
* **Email:** [heba.ahmed.t@gmail.com](mailto:heba.ahmed.t@gmail.com)

### Project Purpose & Reusability
This project was architected by **Eng. Heba Ahmed** to serve as a **Production-Ready Base Template** that can be easily reused and scaled to build any recipe, cooking, or food delivery application with world-class standards.
Instead of being just basic mock screens, it is a fully integrated software foundation that cuts down over 70% of development time for similar apps.

###  Architecture & State Management
To ensure high scalability, code testability, and perfect separation of concerns, the app follows:
* **Clean Architecture:** Divided into strictly separated layers (Data, Domain, Presentation). This decoupling guarantees the ability to switch data sources (from Local to Rest API/Firebase) by changing a single line of code in the Repository layer without touching the UI.
* **Riverpod:** Complete reliance on Riverpod for secure, fast, and fully reactive state management, heavily utilized in the instant search filter, fortune wheel, and favorites system.
* **Dynamic Localization:** Out-of-the-box runtime support for both Arabic and English using standard Flutter `ARB` localization files.
* **Dynamic Theme:** Fully polished support for Light and Dark modes seamlessly matching the phone's system settings.

###  Key Features Available
1. **Smart Search Widget:** An intelligent, reactive search field embedded inside the `HomePage` that instantaneously filters through titles, descriptions, and ingredients while dynamically morphing the UI.
2. **Fortune Wheel:** A gamified, interactive wheel that suggests a random meal for users to solve the "what to cook today" dilemma, utilizing custom animations and full state management.
3. **Local Data Caching:** A robust local caching structure using `SharedPreferences` synchronized with `Riverpod` to safely manage user preferences and the favorites list.
4. **Clean UI/UX:** Sleek, modern interfaces complying with Material Design 3 guidelines, featuring an adaptive, professional round app icon for Android & iOS systems.

---

## الهيكلية المشتركة للمجلدات / Project Folder Structure

```text
lib/
│
├── core/                           # Shared core components
│   ├── localization/               # Localization settings & ARB files (ar/en)
│   ├── navigation/                 # Central navigation & Single Scaffold architecture
│   └── theme/                      # Styling & App Themes (Light/Dark)
│
└── features/                       # App features grouped by module
    └── recipes/                    # Recipes & Categories feature
        ├── data/                   # Data Layer (Data Sources & Models)
        │   ├── datasources/        # Local Data Source implementation
        │   ├── models/             # Data Models (JSON Parsing)
        │   └── repositories/       # Implementation of Repositories
        │
        ├── domain/                 # Domain Layer (Pure Business Logic - Zero Flutter dependency)
        │   ├── entities/           # Core Entities
        │   ├── repositories/       # Repository Interfaces
        │   └── usecases/           # Usecases (GetRecipes, ToggleFavorite...)
        │
        └── presentation/           # Presentation Layer (UI & State Management)
            ├── pages/              # Screen Widgets (HomePage, DetailsPage...)
            ├── providers/          # State Management Providers (Riverpod)
            └── widgets/            # Reusable sub-widgets (Cards, TextFields)


Getting Started
1-Clone the repository:
git clone [https://github.com/your-username/matbakh_libya.git](https://github.com/your-username/matbakh_libya.git)


2-Fetch all dependencies:
flutter pub get

3-Generate localization files:
flutter gen-l10n


4-Run the application:
flutter run

 Note for Clients 
This application showcases the strict architectural principles I follow as a software engineer; clean, organized, and production-ready code prepared to be scaled commercially to fit your business requirements perfectly.