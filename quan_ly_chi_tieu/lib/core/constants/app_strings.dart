/// All user-facing strings centralized for easy maintenance & localization.
abstract final class AppStrings {
  // ─── App ───────────────────────────────────────────────────────
  static const String appName = 'PennyPal';
  static const String appTagline = 'Quản lý tài chính thông minh';

  // ─── Navigation ────────────────────────────────────────────────
  static const String navHome = 'Trang chủ';
  static const String navInsights = 'Thống kê';
  static const String navAdd = 'Thêm';
  static const String navCurrency = 'Tỷ giá';
  static const String navProfile = 'Cá nhân';

  // ─── Home Screen ───────────────────────────────────────────────
  static const String greeting = 'Chào buổi sáng 👋';
  static const String greetingQuestion = 'Sẵn sàng tiết kiệm chưa?';
  static const String dataEntryReminder = 'Dữ liệu nhập liệu thủ công';
  static const String totalBalance = 'Số dư ví bạn';
  static const String currency = 'VND';
  static const String income = 'Thu nhập';
  static const String expense = 'Chi tiêu';
  static const String record = 'Ghi thu';
  static const String recordExpense = 'Ghi chi';
  static const String transactionHistory = 'Lịch sử nhập liệu';
  static const String viewAll = 'Xem tất cả';
  static const String today = 'Hôm nay';
  static const String yesterday = 'Hôm qua';

  // ─── Insights Screen ──────────────────────────────────────────
  static const String monthlyInsights = 'Thống kê tháng';
  static const String spendingMix = 'Phân bổ chi tiêu';
  static const String expenses = 'CHI TIÊU';
  static const String incomeLabel = 'THU NHẬP';
  static const String expensesLabel = 'CHI TIÊU';

  // ─── Add Expense Screen ────────────────────────────────────────
  static const String addExpenseTitle = 'Thêm Chi Tiêu';
  static const String addIncomeTitle = 'Thêm Thu Nhập';
  static const String currencySwitch = 'Chuyển đổi tiền tệ';
  static const String converted = 'QUY ĐỔI';
  static const String changeLabel = 'Đổi';
  static const String selectCategory = 'Chọn hạng mục';
  static const String saveExpense = 'Lưu chi tiêu';
  static const String saveIncome = 'Lưu thu nhập';

  // ─── Category Screen ──────────────────────────────────────────
  static const String newCategory = 'Danh mục mới';
  static const String categoryName = 'Tên danh mục';
  static const String categoryNameHint = 'Nhập tên danh mục...';
  static const String selectIcon = 'Chọn biểu tượng';
  static const String preview = 'Xem trước';
  static const String previewDescription = 'Danh mục của bạn';
  static const String saveCategory = 'Lưu danh mục';

  // ─── Profile Screen ───────────────────────────────────────────
  static const String profile = 'Cá Nhân';
  static const String memberSince = 'THÀNH VIÊN TỪ';
  static const String fullName = 'Họ và Tên';
  static const String birthYear = 'Năm sinh';
  static const String password = 'Mật khẩu';


  static const String security = 'Bảo mật';
  static const String language = 'Ngôn ngữ';
  static const String logout = 'Đăng xuất';
  static const String logoutConfirmTitle = 'Xác nhận đăng xuất';
  static const String logoutConfirmMessage =
      'Bạn có chắc chắn muốn đăng xuất không?';
  static const String logoutSuccess = 'Đã đăng xuất';
  static const String saveChanges = 'Lưu thay đổi';

  // ─── Categories ────────────────────────────────────────────────
  static const String catFood = 'Ăn uống';
  static const String catServices = 'Dịch vụ';
  static const String catTransport = 'Di chuyển';
  static const String catRent = 'Nhà ở';
  static const String catShopping = 'Mua sắm';
  static const String catHealth = 'Sức khỏe';
  static const String catFun = 'Giải trí';
  static const String catOther = 'Khác';
  static const String catSalary = 'Lương';
  static const String catFoodDining = 'Ăn uống';
  static const String catFunHobby = 'Sở thích';

  // ─── Currency Converter ─────────────────────────────────────────
  static const String currencyConverter = 'Đổi Ngoại Tệ';
  static const String convertButton = 'Chuyển Đổi';
  static const String from = 'Từ';
  static const String to = 'Sang';
  static const String selectCurrency = 'Chọn loại tiền';
  static const String popularRates = 'Tỷ Giá Phổ Biến';
  static const String lastUpdated = 'Cập nhật lần cuối';
  static const String enterAmount = 'Vui lòng nhập số tiền';
  static const String conversionError = 'Không thể chuyển đổi';

  // ─── All Transactions ──────────────────────────────────────────
  static const String allTransactions = 'Tất Cả Giao Dịch';
  static const String searchTransactions = 'Tìm kiếm giao dịch...';
  static const String filterAll = 'Tất cả';
  static const String filterIncome = 'Thu nhập';
  static const String filterExpense = 'Chi tiêu';
  static const String noTransactions = 'Chưa có giao dịch';
  static const String noSearchResults = 'Không tìm thấy kết quả';
  static const String startTracking = 'Bắt đầu ghi lại chi tiêu của bạn';
  static const String selectMultiple = 'Chọn nhiều';
  static const String selectAllItems = 'Chọn tất cả';
  static const String deselectAll = 'Bỏ chọn tất cả';
  static const String deleteSelected = 'Xóa đã chọn';
  static const String confirmDelete = 'Xác nhận xóa';
  static const String confirmDeleteMultiple = 'Bạn có chắc muốn xóa %s giao dịch đã chọn?';
  static const String deleted = 'Đã xóa';
  static const String deleteError = 'Không thể xóa giao dịch';
  static const String transactions = 'giao dịch';
  static const String total = 'Tổng';

  // ─── Profile Stats ─────────────────────────────────────────────
  static const String financialStats = 'Thống Kê Tài Chính';
  static const String balance = 'Số dư';
  static const String transactionCount = 'Giao dịch';
  static const String quickAccess = 'Truy Cập Nhanh';
  static const String allTransactionsAction = 'Tất Cả\nGiao Dịch';

  // ─── Common ────────────────────────────────────────────────────
  static const String loading = 'Đang tải...';
  static const String error = 'Có lỗi xảy ra';
  static const String retry = 'Thử lại';
  static const String noData = 'Chưa có dữ liệu';
  static const String save = 'Lưu';
  static const String cancel = 'Hủy';
  static const String delete = 'Xóa';
  static const String edit = 'Sửa';
}
