# TRƯỜNG ĐẠI HỌC CÔNG NGHỆ SÀI GÒN  
# KHOA CÔNG NGHỆ THÔNG TIN  
---oOo---

## ĐỒ ÁN  
### XÂY DỰNG PHẦN MỀM THIẾT BỊ DI ĐỘNG

**Tên đề tài:** Xây dựng ứng dụng quản lý tài chính cá nhân **PennyPal** (Quản lý chi tiêu) trên nền tảng di động đa nền tảng (Android/iOS) sử dụng Flutter và Firebase.

**Nhóm môn học:** […………………………]

**Sinh viên thực hiện:**

| STT | DS | MSSV | Họ & Tên | Điểm |
|-----|----|------|----------|------|
| 1   |    |      |          |      |

**Người hướng dẫn:** ThS. HOÀNG KHUÊ

| Nhận xét | Kí xác nhận |
|----------|-------------|
| Cuốn:    |             |
| Ứng dụng |             |

**TP. HỒ CHÍ MINH – NĂM 2026**

---

## MỤC LỤC

| | | Trang |
|--|--|--------|
| **CHƯƠNG 1.** | **TỔNG QUAN VỀ ỨNG DỤNG QUẢN LÝ TÀI CHÍNH CÁ NHÂN PENNYPAL** | 1 |
| 1.1. | Tổng quan về các chức năng của ứng dụng | 1 |
| 1.2. | Mô hình triển khai (deploy) của ứng dụng | 2 |
| **CHƯƠNG 2.** | **CƠ SỞ DỮ LIỆU CỦA ỨNG DỤNG** | 3 |
| 2.1. | Giới thiệu về CSDL và DBMS | 3 |
| 2.2. | Sơ đồ CSDL mức vật lý | 5 |
| 2.3. | Hiện thực cơ sở dữ liệu | 6 |
| 2.4. | Ràng buộc toàn vẹn dữ liệu (ứng dụng, giao dịch, bảo mật) | 8 |
| **CHƯƠNG 3.** | **CÀI ĐẶT ỨNG DỤNG** | 9 |
| 3.1. | Kết nối cơ sở dữ liệu và dịch vụ backend | 9 |
| 3.2. | Giao diện của ứng dụng | 11 |
| **CHƯƠNG 4.** | **TÀI LIỆU THAM KHẢO** | 14 |

---

## MỤC LỤC HÌNH

*(Sinh viên chèn ảnh chụp màn hình thực tế từ thiết bị/emulator và cập nhật số trang sau khi đưa vào Word.)*

| Hình | Nội dung gợi ý | Trang |
|------|----------------|--------|
| Hình 1 | Cấu trúc dữ liệu Firestore: `users/{uid}` và các collection con | 5 |
| Hình 2 | Màn hình Home – tổng quan số dư, thu/chi, ngân sách | 11 |
| Hình 3 | Màn hình Insights – biểu đồ phân tích theo danh mục | 12 |
| Hình 4 | Màn hình thêm giao dịch (thu/chi) và bàn phím số | 12 |
| Hình 5 | Màn hình đổi ngoại tệ | 13 |
| Hình 6 | Màn hình hồ sơ / cài đặt | 13 |

---

## MỤC LỤC BẢNG BIỂU

| Bảng | Nội dung | Trang |
|------|----------|--------|
| Bảng 1 | Thuộc tính các “bảng” logic (collection/document) trên Firestore | 6 |
| Bảng 2 | Danh sách chức năng và mô tả ngắn | 2 |

---

# CHƯƠNG 1. TỔNG QUAN VỀ ỨNG DỤNG QUẢN LÝ TÀI CHÍNH CÁ NHÂN PENNYPAL

## 1.1. Tổng quan về các chức năng của ứng dụng

### 1.1.1. Mục đích phục vụ

**PennyPal** (tên dự án trong mã nguồn: `quan_ly_chi_tieu`) là ứng dụng di động hỗ trợ người dùng **theo dõi thu – chi**, **phân loại theo danh mục**, **theo dõi ngân sách**, **xem báo cáo trực quan** và **đổi ngoại tệ** nhằm quản lý tài chính cá nhân hằng ngày một cách nhanh chóng, có cấu trúc và đồng bộ qua tài khoản đăng nhập. Ứng dụng hướng tới người dùng phổ thông (sinh viên, nhân viên văn phòng) cần một công cụ gọn nhẹ, giao diện Material 3 hiện đại, chạy được trên **Android và iOS** nhờ framework **Flutter**.

### 1.1.2. Sơ đồ phân rã chức năng

Sơ đồ sau mô tả phân rã chức năng theo hướng **người dùng cuối** (chức năng nghiệp vụ), phù hợp với cấu trúc mã nguồn theo module `features/` (Clean Architecture).

```mermaid
flowchart TB
  subgraph A[PennyPal]
    A1[Đăng ký / Đăng nhập]
    A2[Trang chủ - Tổng quan tài chính]
    A3[Giao dịch - Danh sách đầy đủ]
    A4[Thêm thu hoặc chi]
    A5[Danh mục - Tạo mới]
    A6[Phân tích - Insights]
    A7[Đổi ngoại tệ]
    A8[Hồ sơ - Cài đặt]
  end
  A1 --> A2
  A2 --> A3
  A2 --> A4
  A4 --> A5
  A2 --> A6
  A2 --> A7
  A2 --> A8
```

### 1.1.3. Mô tả từng chức năng

**Bảng 2. Danh sách chức năng chính**

| STT | Chức năng | Mô tả |
|-----|-----------|--------|
| 1 | Xác thực người dùng | Đăng ký, đăng nhập bằng email/mật khẩu qua **Firebase Authentication**; trạng thái đăng nhập điều hướng tự động (GoRouter). |
| 2 | Khởi tạo dữ liệu mặc định | Khi đăng ký, hệ thống tạo hồ sơ người dùng trên Firestore, gieo sẵn **8 danh mục chi** (ăn uống, dịch vụ, …) và một **ngân sách mặc định** (ví dụ ngân sách ăn uống theo tuần). |
| 3 | Trang chủ (Home) | Hiển thị **số dư**, tổng **thu / chi**, **giao dịch gần đây**, **tiến độ ngân sách** đang hoạt động. |
| 4 | Thêm giao dịch | Nhập số tiền (bàn phím số tùy chỉnh), chọn loại **thu** hoặc **chi**, chọn danh mục, ghi chú; hiển thị quy đổi nhanh sang một số ngoại tệ phổ biến khi có tỷ giá. |
| 5 | Danh sách giao dịch | Xem toàn bộ lịch sử, hỗ trợ thao tác xóa (đơn/lô) tùy theo hiện thực màn hình. |
| 6 | Danh mục | Tạo danh mục mới với tên, màu, biểu tượng (icon picker). |
| 7 | Insights | Thống kê chi theo danh mục, biểu đồ (thư viện `fl_chart`). |
| 8 | Đổi ngoại tệ | Nhập số tiền, chọn cặp tiền, lấy tỷ giá từ API (có cache). |
| 9 | Hồ sơ | Xem/sửa thông tin cá nhân, ảnh đại diện (Firebase Storage nếu được cấu hình), tùy chọn thông báo. |

*(Chi tiết luồng điều hướng: shell dưới cùng gồm các tab Home, Insights, Currency, Profile; nút **FAB** giữa màn hình mở màn hình thêm giao dịch; các route `/login`, `/register`, `/new-category`, v.v.)*

## 1.2. Mô hình triển khai (deploy) của ứng dụng

### 1.2.1. Mô tả bằng lời

Ứng dụng **Flutter** đóng gói thành **APK/AAB** (Android) hoặc **IPA** (iOS) cài đặt trực tiếp trên thiết bị người dùng. Phía máy chủ sử dụng nền tảng **Google Firebase**: **Authentication** quản lý danh tính; **Cloud Firestore** lưu trữ dữ liệu người dùng theo mô hình **document – collection**; **Firebase Storage** (trong stack dự án) phục vụ lưu file như ảnh đại diện nếu tính năng được kích hoạt. Một phần chức năng (tỷ giá) gọi **API REST** bên thứ ba qua HTTPS. Mô hình này thuộc dạng **BaaS (Backend as a Service)**: nhà phát triển không tự vận hành máy chủ cơ sở dữ liệu quan hệ truyền thống mà tận dụng hạ tầng đám mây của Google.

### 1.2.2. Mô hình hóa mô hình triển khai

```mermaid
flowchart LR
  subgraph Client[Thiết bị di động]
    APP[Ứng dụng Flutter]
  end
  subgraph Google[Google Firebase]
    AUTH[Firebase Auth]
    FS[Cloud Firestore]
    STG[Firebase Storage]
  end
  subgraph External[Dịch vụ ngoài]
    API[API tỷ giá HTTPS]
  end
  APP --> AUTH
  APP --> FS
  APP --> STG
  APP --> API
```

**Ý nghĩa:** người dùng chỉ tương tác với app; mọi dữ liệu nhạy cảm sau đăng nhập được phân tách theo **UID** trên Firestore (`users/{uid}/...`), giúp cô lập dữ liệu giữa các tài khoản.

---

# CHƯƠNG 2. CƠ SỞ DỮ LIỆU CỦA ỨNG DỤNG

## 2.1. Giới thiệu về CSDL và DBMS

### 2.1.1. Loại cơ sở dữ liệu được chọn và lý do

Dự án sử dụng **CSDL NoSQL dạng tài liệu (document-oriented)** qua dịch vụ **Cloud Firestore** của Firebase. Lý do lựa chọn có thể trình bày trong báo cáo như sau:

1. **Phù hợp ứng dụng di động thời gian thực:** Firestore hỗ trợ đồng bộ và truy vấn theo collection, phù hợp mô hình dữ liệu giao dịch theo người dùng.  
2. **Tích hợp sẵn với Firebase Auth:** mỗi người dùng có `uid` cố định, thuận tiện để tổ chức đường dẫn dữ liệu `users/{uid}/transactions`, v.v.  
3. **Giảm gánh nặc vận hành:** không cần cài đặt SGBD trên máy chủ riêng, bảo trì bản vá, sao lưu ở mức cơ bản do Google quản lý theo gói dịch vụ.  
4. **Mô hình phát triển nhanh:** schema linh hoạt, phù hợp giai đoạn đồ án/MVP; có thể bổ sung trường dữ liệu mà ít ảnh hưởng migration như CSDL quan hệ.

**Lưu ý học thuật:** với đồ án yêu cầu **PDM quan hệ + trigger/procedure**, sinh viên có thể bổ sung phụ lục so sánh: *“Nếu hiện thực bằng PostgreSQL thì bảng `transactions` sẽ có FK tới `categories`…”* — phần hiện thực thực tế của mã nguồn là **Firestore**, không phải MySQL/PostgreSQL.

### 2.1.2. Hệ quản trị CSDL (DBMS) và lý do

**DBMS** trong trường hợp này là **Cloud Firestore** (một phần của nền tảng Firebase/Google Cloud). Firestore cung cấp API truy cập từ SDK phía client (Flutter) với mô hình bảo mật dựa trên **Security Rules** (khuyến nghị cấu hình trên console Firebase để chỉ `request.auth.uid` được đọc/ghi nhánh `users/{uid}` của chính họ).

---

## 2.2. Sơ đồ CSDL mức vật lý

Ở Firestore, “mức vật lý” thể hiện qua **cấu trúc collection – document**. Gốc dữ liệu người dùng được tổ chức trong lớp `FirestoreRefs` như sau:

- `users` *(collection)*  
  - `{uid}` *(document – hồ sơ: name, email, birthYear, …)*  
    - `transactions` *(subcollection)*  
    - `categories` *(subcollection)*  
    - `budgets` *(subcollection)*  

**Hình 1 (gợi ý):** chụp từ Firebase Console → Firestore → Data, làm nổi nhánh `users/<uid>/`.

**Sơ đồ khái niệm (ER-style cho NoSQL)** — thể hiện quan hệ logic “thuộc về người dùng”:

```mermaid
erDiagram
  USER ||--o{ TRANSACTION : owns
  USER ||--o{ CATEGORY : owns
  USER ||--o{ BUDGET : owns
  USER {
    string id PK
    string name
    string email
    int birthYear
    string memberSince
    bool notificationsEnabled
    string avatarUrl
  }
  TRANSACTION {
    string id PK
    string title
    double amount
    string type
    string categoryId
    string categoryName
    int categoryIconCode
    int categoryColorValue
    datetime createdAt
    string note
  }
  CATEGORY {
    string id PK
    string name
    int iconCode
    int colorValue
    datetime createdAt
  }
  BUDGET {
    string id PK
    string name
    double totalAmount
    double spentAmount
    datetime startDate
    datetime endDate
  }
```

Trong hiện thực Firestore, **không có khóa ngoại cứng** như SQL; quan hệ “giao dịch thuộc danh mục” được **denormalize** (lưu `categoryId`, `categoryName`, màu, icon ngay trong document giao dịch) để đọc nhanh trên mobile.

---

## 2.3. Hiện thực cơ sở dữ liệu

Dữ liệu được ánh xạ trong mã nguồn bằng các **entity** Dart (`TransactionEntity`, `CategoryEntity`, `BudgetEntity`, `UserEntity`) với phương thức `toMap()` / `fromMap()` để tuần tự hóa sang JSON/Firestore.

**Bảng 1. Cấu trúc logic các collection (tương đương bảng quan hệ)**

| Đường dẫn / “Bảng” logic | Khóa | Các trường chính |
|--------------------------|------|------------------|
| `users/{uid}` | `uid` | `name`, `email`, `birthYear`, `avatarUrl`, `memberSince`, `notificationsEnabled` |
| `users/{uid}/transactions/{id}` | `id` | `title`, `amount`, `type` (expense/income), `categoryId`, `categoryName`, `categoryIconCode`, `categoryColorValue`, `createdAt`, `note` |
| `users/{uid}/categories/{id}` | `id` | `name`, `iconCode`, `colorValue`, `createdAt` |
| `users/{uid}/budgets/{id}` | `id` | `name`, `totalAmount`, `spentAmount`, `startDate`, `endDate` |

**Truy vấn tiêu biểu:** lấy danh sách giao dịch sắp xếp `createdAt` giảm dần; lấy ngân sách “đang hoạt động” bằng cách đọc **một** document đầu tiên trong `budgets` (giới hạn 1 bản ghi).

**Lưu trữ local bổ trợ:** ứng dụng dùng `shared_preferences` cho các giá trị cấu hình nhẹ trên máy (không thay thế Firestore cho dữ liệu giao dịch chính).

---

## 2.4. Cài đặt ràng buộc toàn vẹn dữ liệu (tương đương Function – Procedure – Trigger)

Đồ án mẫu của khoa thường dùng **Function / Procedure / Trigger** trong SGBD quan hệ. Trên Firestore + Flutter của đề tài này, **toàn vẹn và nhất quán** được thực hiện qua các lớp sau (có thể liệt kê trong báo cáo như “ánh xạ khái niệm”):

| Khái niệm SQL | Cách hiện thực trong đề tài |
|---------------|-----------------------------|
| **Ràng buộc miền giá trị** | Trong `AddExpenseNotifier.saveExpense()`: bắt buộc `amount > 0` và đã chọn danh mục; nếu không đủ điều kiện thì báo lỗi và không ghi Firestore. |
| **“Procedure” ghi dữ liệu** | `HomeFirestoreDatasource.addTransaction()` thực hiện `set` document; cập nhật ngân sách qua `updateBudgetSpent()` khi nghiệp vụ yêu cầu. |
| **Giao dịch (transaction) / batch** | `deleteTransactions()` dùng **WriteBatch** của Firestore để xóa nhiều document trong một lần `commit`, giảm trạng thái không nhất quán tạm thời. |
| **Trigger (mức server)** | *Khuyến nghị bổ sung trong đồ án:* dùng **Cloud Functions for Firebase** hoặc **Firestore Security Rules** để từ chối ghi nếu `request.auth.uid` khác `uid` trong đường dẫn — tương đương trigger bảo vệ dòng dữ liệu. |

Ngoài ra, **Firebase Authentication** đảm bảo chỉ người có thông tin đăng nhập hợp lệ mới vào được luồng dữ liệu chính; kết hợp **Security Rules** (cần cấu hình đầy đủ trên console) để hoàn thiện tầng toàn vẹn **phía máy chủ**.

---

# CHƯƠNG 3. CÀI ĐẶT ỨNG DỤNG

## 3.1. Kết nối cơ sở dữ liệu

### 3.1.1. Khởi tạo Firebase trong Flutter

Trong `main.dart`, ứng dụng gọi `WidgetsFlutterBinding.ensureInitialized()`, sau đó `Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)` để nạp cấu hình nền tảng (Android/iOS/Web) sinh ra từ FlutterFire CLI. Toàn bộ cây widget được bọc trong `ProviderScope` của **Riverpod** để tiêm phụ thuộc.

### 3.1.2. Provider và phạm vi dữ liệu theo UID

File `firebase_service.dart` khai báo:

- `firebaseAuthProvider`, `firestoreProvider`, `firebaseStorageProvider`  
- Lớp `FirestoreRefs` tập trung đường dẫn: `userDoc`, `transactionsCol`, `categoriesCol`, `budgetsCol`.

Nhờ vậy, mọi datasource (ví dụ `HomeFirestoreDatasource`) chỉ truy cập **`users/{uid}/...`** của người đang đăng nhập, tránh lẫn dữ liệu.

### 3.1.3. Kiến trúc phần mềm và luồng dữ liệu

Ứng dụng tuân theo **Clean Architecture** chia lớp **domain – data – presentation** theo từng feature; **Repository pattern** tách interface khỏi hiện thực Firestore; **StateNotifier + Riverpod** quản lý trạng thái màn hình.

**Luồng thêm giao dịch (rút gọn):** UI → `AddExpenseNotifier.saveExpense()` → `AddExpenseUseCase` → `ExpenseRepositoryImpl` → `HomeRepositoryImpl` → `HomeFirestoreDatasource.addTransaction()` → Firestore.

### 3.1.4. Điều hướng và bảo vệ route

`GoRouter` cấu hình `redirect`: người chưa đăng nhập không vào được các tab chính; người đã đăng nhập không quay lại `/login` hoặc `/register`. Điều này góp phần **an toàn trải nghiệm** và nhất quán với trạng thái phiên.

---

## 3.2. Giao diện của ứng dụng

### 3.2.1. Nguyên tắc thiết kế

- **Material 3**, bảng màu chủ đạo xanh chanh (`#A8D84E`), nền kem (`#F8F6F0`), chữ **Poppins** (Google Fonts).  
- **Bottom navigation** bốn tab; **FAB** tròn gradient ở giữa để thêm giao dịch.  
- Hiệu ứng chuyển cảnh: **fade** khi đổi tab, **slide-up** cho các màn hình dạng modal (thêm chi, danh mục mới).

### 3.2.2. Mô tả các màn hình chính (kèm chỗ chèn hình)

**Hình 2 – Home:** hiển thị thẻ tổng quan số dư, tổng thu/chi, danh sách giao dịch gần đây, vòng tiến độ ngân sách (nếu có dữ liệu). Người dùng có thể điều hướng tới danh sách đầy đủ.

**Hình 3 – Insights:** biểu đồ (donut/bar tùy hiện thực) minh họa tỷ trọng chi theo từng danh mục; hỗ trợ nhận định nhanh “chi nhiều ở đâu”.

**Hình 4 – Thêm giao dịch:** bàn phím số tùy chỉnh; chọn **Thu / Chi**; chọn danh mục dạng chip; ô ghi chú; khu vực quy đổi ngoại tệ khi có dữ liệu tỷ giá.

**Hình 5 – Đổi ngoại tệ:** hai thẻ “Từ / Sang”, nút hoán đổi cặp tiền, hiển thị thời điểm cập nhật tỷ giá gần nhất.

**Hình 6 – Profile:** thông tin cá nhân, năm sinh, trạng thái thông báo, v.v.

### 3.2.3. Yêu cầu và hướng dẫn build

- **Flutter SDK** và **Dart SDK** phiên bản tối thiểu theo `pubspec.yaml` (ví dụ SDK ^3.8.1).  
- Lệnh: `flutter pub get`, chạy `flutter run`, build phát hành `flutter build apk --release`.  
- Cần file cấu hình Firebase (`google-services.json`, `GoogleService-Info.plist`, `firebase_options.dart`) khớp với project Firebase của nhóm.

---

# CHƯƠNG 4. TÀI LIỆU THAM KHẢO

Chú ý: trích dẫn trong luận văn/báo cáo khi dùng Word nên bật **References → Citations & Bibliography** và chọn kiểu **IEEE** cho phần trích dẫn trong lời văn; phần dưới đây là danh mục mẫu theo tinh thần IEEE (đã rút gọn URL đầy đủ).

**Sách**

[1] E. Gamma *et al.*, *Design Patterns: Elements of Reusable Object-Oriented Software*, 1st ed. Boston, MA, USA: Addison-Wesley, 1994.

[2] R. C. Martin, *Clean Architecture: A Craftsman’s Guide to Software Structure and Design*. Boston, MA, USA: Prentice Hall, 2017.

**Tài liệu kỹ thuật / Website**

[3] Google LLC, “Flutter documentation,” *Flutter dev docs*, 2026. [Online]. Available: https://docs.flutter.dev/

[4] Google LLC, “Firebase documentation,” *Firebase Google*, 2026. [Online]. Available: https://firebase.google.com/docs

[5] Google LLC, “Cloud Firestore,” *Firebase Google*, 2026. [Online]. Available: https://firebase.google.com/docs/firestore

[6] Google LLC, “Firebase Authentication,” *Firebase Google*, 2026. [Online]. Available: https://firebase.google.com/docs/auth

[7] Dart team, “Dart language tour,” *Dart dev*, 2026. [Online]. Available: https://dart.dev/language

[8] “Riverpod documentation,” *Riverpod*, 2026. [Online]. Available: https://riverpod.dev/

[9] “Material Design 3,” *Material Design*, 2026. [Online]. Available: https://m3.material.io/

[10] “fl_chart,” *pub.dev*, 2026. [Online]. Available: https://pub.dev/packages/fl_chart

[11] “go_router,” *pub.dev*, 2026. [Online]. Available: https://pub.dev/packages/go_router

[12] ExchangeRate-API, “ExchangeRate-API documentation,” 2026. [Online]. Available: https://www.exchangerate-api.com/docs/overview

---

**Phụ lục gợi ý cho sinh viên (không tính vào số trang chính nếu giáo viên không yêu cầu)**

- Chèn ảnh chụp màn hình thật từ emulator/điện thoại vào Word, đánh số hình thống nhất với Mục lục hình.  
- Điền **MSSV, họ tên, nhóm**, năm báo cáo trên trang bìa.  
- Nếu giáo viên bắt buộc **SQL + trigger**, có thể thêm chương phụ so sánh thiết kế quan hệ tương đương với schema Firestore hiện tại.

---

*Tài liệu này được tổng hợp tự động từ mã nguồn dự án `quan_ly_chi_tieu` (PennyPal) và README kèm theo; sinh viên chỉnh sửa lời văn cho phù hợp quy định lớp và bổ sung hình ảnh minh họa.*
