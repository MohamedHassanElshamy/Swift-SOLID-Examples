# 🚀 Swift SOLID Examples

مستودع (Repo) مبسط وعملي يشرح مبادئ تصميم البرمجيات **SOLID Principles** في لغة Swift باستخدام أمثلة برمجية صغيرة، واضحة، ومن واقع التطوير الفعلي.

---

## 🎯 هدف المشروع

يركز هذا المشروع على:
- شرح مبادئ SOLID بشكل عملي بعيداً عن التعقيد النظري الجاف.
- تقديم أمثلة بكود Swift نظيف، سهل التشغيل، والفهم.
- توضيح كيف تساعد هذه المبادئ على كتابة كود أوضح، وأسهل في التعديل، الصيانة، والاختبار (Unit Testing).

### 🧩 المبادئ المغطاة في المشروع:
- `S` 🧠 Single Responsibility Principle (مبدأ المسؤولية الواحدة)
- `O` 🔓 Open/Closed Principle (مبدأ المفتوح/المغلق)
- `L` 🔄 Liskov Substitution Principle (مبدأ ليسكوف للاستبدال)
- `I` ✂️ Interface Segregation Principle (مبدأ فصل الواجهات)
- `D` 🔌 Dependency Inversion Principle (مبدأ عكس الاعتمادية)

---

## 💻 تشغيل المشروع

تأكد من تثبيت لغة **Swift** على جهازك، ثم قم بتشغيل الأمر التالي في الـ Terminal:

```bash
swift run
```
سيقوم المشروع بطباعة نتائج تشغيل وتجربة كل المبادئ مباشرة في الـ Terminal.

---

## 📁 هيكل المشروع (Project Structure)

```text
Swift-SOLID-Examples/
├── Package.swift
├── README.md
└── Sources/
    └── SwiftSOLIDExamples/
        ├── main.swift
        ├── SingleResponsibilityExamples.swift
        ├── OpenClosedExamples.swift
        ├── LiskovSubstitutionExamples.swift
        ├── InterfaceSegregationExamples.swift
        └── DependencyInversionExamples.swift
```

---

## 🤔 ما هي الـ SOLID؟

الـ **SOLID** هي عبارة عن خمسة مبادئ أساسية في هندسة وتصميم البرمجيات (Object-Oriented Design)، صاغها *Robert C. Martin (Uncle Bob)*. تهدف هذه المبادئ إلى تحسين جودة الكود ليكون:

- أوضح وأسهل في الفهم للمطورين.
- أكثر مرونة وقابلية للتوسع والنمو مع حجم المشروع.
- أسهل في كتابة الاختبارات الآلية (Unit Tests).
- أسهل في التطوير والصيانة الدورية.
- أقل ارتباطاً وتداخلاً (Low Coupling) بين مكونات النظام المختلفة.

---

## 1) 🧠 Single Responsibility Principle (SRP)

### 💡 الفكرة
كل كلاس (Class) أو وحدة برمجية يجب أن تكون لها **مسؤولية واحدة فقط**، وبالتالي يكون لها **سبب واحد فقط للتغيير**.

**بمعنى أبسط:**
- لا تجعل كلاس واحدة هي "البطل الخارق" الذي يقوم بالتحقق من البيانات (Validation)، وتنفذ طلبات الشبكة (Network Requests)، وتتحكم في التنقل بين الشاشات (Navigation)، وتمسك ببيانات الإحصائيات (Analytics).
- الأفضل دائماً هو فصل كل مسؤولية في مكون (Component) مستقل بذاته.

### 🛠️ المثال

```swift
final class LoginValidator {
    func isValid(email: String, password: String) -> Bool {
        email.contains("@") && password.count >= 6
    }
}

protocol AuthServicing {
    func login(email: String, password: String) async throws
}

protocol LoginRouting {
    func goToHome()
}

final class LoginViewModel {
    private let validator: LoginValidator
    private let authService: AuthServicing
    private let router: LoginRouting

    init(
        validator: LoginValidator,
        authService: AuthServicing,
        router: LoginRouting
    ) {
        self.validator = validator
        self.authService = authService
        self.router = router
    }

    func login(email: String, password: String) async throws {
        guard validator.isValid(email: email, password: password) else { return }
        try await authService.login(email: email, password: password)
        router.goToHome()
    }
}
```

### ❓ لماذا يعتبر هذا مثالاً على SRP؟
لأننا قمنا بتفتيت المسؤوليات المتشابكة إلى أجزاء مستقلة وواضحة:
- `LoginValidator` ← مسؤول فقط عن صحة المدخلات (Validation).
- `AuthServicing` ← مسؤول فقط عن طلبات الدخول والاتصال بالخادم.
- `LoginRouting` ← مسؤول فقط عن الملاحة والتنقل (Navigation).
- `LoginViewModel` ← يقوم فقط بعملية التنسيق (Orchestration) بين هذه الخدمات دون معرفة تفاصيل تنفيذها.

### ✨ الفائدة
- كود أنظف وأقصر.
- سهولة تامة في عمل Mocking واختبار الكود (Testing).
- إذا تغيرت شروط الـ Validation مثلاً، لن نلمس كود الـ Network أو الـ Navigation.

---

## 2) 🔓 Open/Closed Principle (OCP)

### 💡 الفكرة
المنطق البرمجي والـ Classes يجب أن تكون:
- **مفتوحة للتمدد والتوسيع** (Open for extension).
- **مغلقة أمام التعديل المباشر** (Closed for modification).

**بمعنى أبسط:**
- يجب أن أكون قادراً على إضافة ميزات وسلوكيات جديدة للسيستم، دون الحاجة لفتح الكود القديم المكتوب والمستقر وتعديله يدوياً في كل مرة.

### 🛠️ المثال

```swift
protocol PaymentMethod {
    func pay(amount: Double)
}

final class CardPayment: PaymentMethod {
    func pay(amount: Double) {
        print("Paid \(amount) by Card")
    }
}

final class WalletPayment: PaymentMethod {
    func pay(amount: Double) {
        print("Paid \(amount) by Wallet")
    }
}

final class PaymentProcessor {
    private let paymentMethod: PaymentMethod

    init(paymentMethod: PaymentMethod) {
        self.paymentMethod = paymentMethod
    }

    func execute(amount: Double) {
        paymentMethod.pay(amount: amount)
    }
}
```
الآن، لو أردنا إضافة طريقة دفع جديدة تماماً (مثل Apple Pay)، سنقوم بالتوسيع فقط دون تعديل الكود المستقر:
```swift
final class ApplePayPayment: PaymentMethod {
    func pay(amount: Double) {
        print("Paid \(amount) by Apple Pay")
    }
}
```

### ❓ لماذا يعتبر هذا مثالاً على OCP؟
لأننا استطعنا إضافة وسيلة دفع جديدة `ApplePayPayment` بكل سهولة دون الحاجة لتغيير سطر واحد داخل الكلاس الرئيسي `PaymentProcessor` أو كتابة جمل شرطية ضخمة مثل `switch` أو `if/else` بداخلها.

### ✨ الفائدة
- تسهيل توسعة التطبيق وإضافة ميزات جديدة بسلاسة.
- تقليل التعديل في الكود القديم، مما يحمي النظام من ظهور أخطاء غير متوقعة في الميزات الحالية (Regressions).

---

## 3) 🔄 Liskov Substitution Principle (LSP)

### 💡 الفكرة
أي فئة فرعية (Subclass) أو كائن يطبق واجهة معينة (Protocol) يجب أن يكون قابلاً للاستبدال مكان الفئة الأساسية دون أن يتسبب ذلك في كسر السلوك المتوقع للبرنامج أو حدوث أخطاء غير منطقية.

**بمعنى أبسط:**
- إذا كان البرنامج يتعامل مع واجهة عامة، فيجب على أي نوع يطبق هذه الواجهة أن يحترم شروطها وتوقعاتها ولا يتصرف بشكل غريب يفاجئ الـ Client.

### ✅ التصميم الصحيح (حسب مبدأ LSP)
```swift
protocol FileExporting {
    func export() throws -> Data
}

final class PDFExporter: FileExporting {
    func export() throws -> Data {
        // كود تحويل الملف إلى داتا PDF فعليّة
        Data()
    }
}

final class CSVExporter: FileExporting {
    func export() throws -> Data {
        // كود تحويل الملف إلى داتا CSV فعليّة
        Data()
    }
}
```

### ❌ التصميم السيئ (يكسر مبدأ LSP)
```swift
final class BrokenExporter: FileExporting {
    func export() throws -> Data {
        // يكسر التوقعات تماماً ويتسبب في إيقاف البرنامج فجأة!
        fatalError("Not supported yet!")
    }
}
```

### ❓ لماذا يعتبر هذا مثالاً على LSP؟
لأن كلاً من `PDFExporter` و `CSVExporter` يقومان بالوظيفة المتوقعة منهما عند استبدالهما بالـ Protocol الموحد. بينما الكلاس `BrokenExporter` يكسر العقد والتوقعات ويتسبب في انهيار التطبيق (`fatalError`) بدلاً من تنفيذ السلوك الطبيعي.

### ✨ الفائدة
- إمكانية استبدال الـ Implementations بأمان وثقة تامة وقت التشغيل (Runtime).
- تقليل المفاجآت البرمجية الكارثية والـ Crashes أثناء الاستخدام.

---

## 4) ✂️ Interface Segregation Principle (ISP)

### 💡 الفكرة
لا تجبر أي كلاس أو مستخدم (Client) على الاعتماد على واجهات (Methods/Protocols) هو لا يحتاجها ولا يستخدمها فعلياً.

**بمعنى أبسط:**
- بدلاً من بناء بروتوكول واحد ضخم جداً يحتوي على عشرات الوظائف (Fat Interface)، قم بتقسيم هذه السلوكيات إلى بروتوكولات صغيرة، مركزة ومحددة المسؤولية.

### ❌ التصميم السيئ (يكسر مبدأ ISP)
```swift
protocol MediaManaging {
    func play()
    func pause()
    func record()
    func export()
}
```
*هذا التصميم يجبر بعض المكونات البسيطة (مثل مشغل صوتي عادي) على تنفيذ دوال للتسجيل والإنتاج لا يحتاجها إطلاقاً.*

### ✅ التصميم الصحيح (حسب مبدأ ISP)
```swift
protocol Playable {
    func play()
    func pause()
}

protocol Recordable {
    func record()
}

protocol Exportable {
    func export()
}

// الآن، الكلاس ينفذ فقط ما يحتاجه بدقة
final class AudioPlayer: Playable {
    func play() {
        print("Play audio")
    }

    func pause() {
        print("Pause audio")
    }
}
```

### ❓ لماذا يعتبر هذا مثالاً على ISP؟
لأن الكلاس `AudioPlayer` أصبح يعتمد وينفذ السلوكيات التي يحتاجها فقط (`Playable`)، ولم يعد مجبراً على كتابة دالات فارغة أو غير مدعومة لـ `record` أو `export`.

### ✨ الفائدة
- واجهات برمجية (Interfaces) واضحة ومحددة.
- كتابة كائنات اختبارية (Mocks) أبسط وأسرع بكثير.
- تقليل الارتباط غير الضروري (Unnecessary Coupling) بين المكونات.

---

## 🔌 5) Dependency Inversion Principle (DIP)

### 💡 الفكرة
- المكونات عالية المستوى (High-level modules) لا يجب أن تعتمد على مكونات منخفضة المستوى (Low-level modules). كلاهما يجب أن يعتمد على **التجريد** (Abstractions/Protocols).
- التجريد لا يجب أن يعتمد على التفاصيل؛ بل التفاصيل هي التي تعتمد على التجريد.

**بمعنى أبسط:**
- لا تجعل الـ ViewModel تقوم بإنشاء مثيل (Instance) مباشر لكلاس الـ API بداخلها. الأفضل أن تطلب الـ ViewModel واجهة مجردة (Protocol) من الخارج عن طريق الـ Dependency Injection.

### ❌ التصميم السيئ (يكسر مبدأ DIP)
```swift
final class APIClient {
    func fetchProducts() async throws -> [String] {
        ["iPhone", "iPad"]
    }
}

final class ProductsViewModel {
    // اعتمادية مباشرة وصلبة على كلاس ملموس (Concrete Implementation)
    private let apiClient = APIClient()

    func loadProducts() async throws -> [String] {
        try await apiClient.fetchProducts()
    }
}
```

### ✅ التصميم الصحيح (حسب مبدأ DIP)
```swift
protocol ProductFetching {
    func fetchProducts() async throws -> [String]
}

final class APIClient: ProductFetching {
    func fetchProducts() async throws -> [String] {
        ["iPhone", "iPad"]
    }
}

final class ProductsViewModel {
    // الاعتماد هنا بالكامل على الـ Abstraction (Protocol)
    private let productFetcher: ProductFetching

    init(productFetcher: ProductFetching) {
        self.productFetcher = productFetcher
    }

    func loadProducts() async throws -> [String] {
        try await productFetcher.fetchProducts()
    }
}
```

### ❓ لماذا يعتبر هذا مثالاً على DIP؟
لأن الـ `ProductsViewModel` تحررت من الاعتماد المباشر والصلب على كلاس الـ `APIClient`؛ بل أصبحت تعتمد على العقد المجرد `ProductFetching`. هذا يسمح لنا بتمرير أي كائن ينفذ هذا البروتوكول من الخارج بكل مرونة.

---

## 🗂️ ملفات المشروع بالتفصيل

- **`SingleResponsibilityExamples.swift`:** نماذج لفصل المسؤوليات وتوزيعها بشكل ذكي.
- **`OpenClosedExamples.swift`:** توضيح لكيفية استخدام البروتوكولات لتوسيع الكود دون تعديله.
- **`LiskovSubstitutionExamples.swift`:** أمثلة على الالتزام بالعقود البرمجية وتجنب الـ Crashes.
- **`InterfaceSegregationExamples.swift`:** يوضح كيفية تفتيت الواجهات الضخمة لـواجهات أصغر وأكثر دقة.
- **`DependencyInversionExamples.swift`:** يعرض تطبيق الـ Dependency Injection والاعتماد على الـ Abstractions.
- **`main.swift`:** نقطة الانطلاق لتشغيل واختبار جميع المبادئ السابقة في الـ Console.

---

## 📝 ملاحظات هامة

> ⚠️ **تذكر دائماً:**
> - مبادئ `SOLID` ليست أنماط تصميم جاهزة (Design Patterns)، وليست معمارية تطبيقات (Architecture) مثل MVVM أو Clean Architecture.
> - هي عبارة عن **إرشادات ومبادئ عامة** تساعدك كمطور على التفكير والتصميم السليم لكتابة كود مستدام، مرن، وقابل للتطوير والصيانة بسهولة.
> - تدعم لغة Swift تطبيق هذه المبادئ بأفضل شكل مستفيدة من قوة الـ `protocols` والـ `composition`.

---

## 📄 License

This project is open-source and available for learning and demonstration purposes. Feel free to use it!
