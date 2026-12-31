# 🎬 KỊCH BẢN VIDEO THUYẾT TRÌNH — MIS Quản lý Cụm Sân Thể thao & Cho thuê Dụng cụ

**Nhóm:** Đặng Đoàn Minh Khang (25110227) · Ngô Đức Thành (25110335)  
**Repository:** https://github.com/MihhKhangg/MIS_SanTheThao  
**Thời lượng dự kiến:** 16–20 phút  
**Ký hiệu trong kịch bản:**
- 🖥️ **MÀN HÌNH** — những gì cần hiện trên màn hình khi quay
- 🎙️ **LỜI THOẠI** — câu nói (đọc tự nhiên, không cần thuộc từng chữ)
- 📂 **CODE** — file + dòng cần mở trong IDE (VS Code / IntelliJ / Visual Studio)
- 👤 **[KHANG]** / **[THÀNH]** — người nói (nếu quay 1 người thì đọc hết)

---

## ✅ Chuẩn bị trước khi bấm quay

| Việc | Cách làm |
|---|---|
| Mở IDE với thư mục dự án | Bật thanh **Explorer** bên trái để mở từng thư mục `csharp/`, `java/`, `database/` |
| Mở sẵn app Java Swing | `java -jar java\swing-desktop\target\sport-court-swing-1.0.0.jar` |
| Mở sẵn app C# WinForms | `csharp\SportCourtMIS.WinForms\bin\Release\net8.0-windows\SportCourtMIS.WinForms.exe` |
| Tăng cỡ chữ IDE | Zoom 130–150% cho người xem đọc rõ code & SQL |
| Tắt thông báo Windows | Focus Assist → Alarms only |
| (Tuỳ chọn) Bật SQL Server + Backend | `cd database` → `docker compose up -d` nếu muốn demo **API Mode** |

> 💡 **Mẹo quay:** Quay từng phần thành 1 clip riêng rồi ghép lại — sai phần nào chỉ cần quay lại đúng phần đó.

---

## PHẦN 1 — Ý TƯỞNG ĐỀ TÀI (0:00 – 1:15)

🖥️ **MÀN HÌNH:** Slide tiêu đề hoặc phần mở đầu [README.md](../README.md).

🎙️ **[KHANG]:**
> "Xin chào thầy/cô và các bạn. Nhóm em gồm Đặng Đoàn Minh Khang và Ngô Đức Thành. Hôm nay nhóm em xin trình bày đồ án **Hệ thống thông tin quản lý cụm sân thể thao (Cầu lông / Pickleball) và cho thuê dụng cụ**.
>
> **Ý tưởng xuất phát từ bài toán thực tế:** hiện nay phong trào chơi Cầu lông và Pickleball phát triển rất mạnh, nhiều cơ sở vận hành nhiều cụm sân cùng lúc nhưng vẫn ghi lịch bằng sổ giấy hoặc Excel rời rạc. Điều này dẫn tới 4 vấn đề lớn: **dễ trùng lịch đặt sân**, **nhầm giá theo khung giờ thường/giờ vàng/cuối tuần**, **thất thoát vợt và dụng cụ cho thuê**, và **chủ sân không có báo cáo doanh thu, công nợ tập trung**.
>
> Vì vậy nhóm em xây dựng một hệ thống MIS hoàn chỉnh, đặc biệt là **cài đặt song song hai ứng dụng Desktop bằng C# WinForms và Java Swing**, dùng chung một **Backend Spring Boot** và **cơ sở dữ liệu SQL Server**."

---

## PHẦN 2 — KIẾN TRÚC TỔNG THỂ (1:15 – 2:45)

🖥️ **MÀN HÌNH:** Mục **"2. Kiến trúc hệ thống"** và **sơ đồ ERD (14 thực thể)** trong [README.md](../README.md).

🎙️ **[THÀNH]:**
> "Về kiến trúc, hệ thống chia thành **3 tầng rõ ràng**:
> - **Tầng dữ liệu:** SQL Server với database `SportCourtMIS`, gồm **14 bảng** chuẩn hóa và **4.078 bản ghi mẫu** trải dài 12 tháng.
> - **Tầng nghiệp vụ (Backend):** REST API viết bằng **Java Spring Boot**, chạy ở cổng `8080`, bảo mật bằng **JWT** và phân quyền 3 vai trò (`Admin`, `QuanLy`, `KhachHang`).
> - **Tầng giao diện (Desktop):** Hai ứng dụng độc lập — **C# WinForms (.NET 8)** và **Java Swing** — gọi chung vào bộ REST API này.
>
> Ngoài ra, cả hai app đều hỗ trợ cơ chế **Dual-Mode**: khi có server thì tự động chạy **API Mode** (đọc/ghi SQL Server), còn khi offline thì tự chuyển sang **Demo Mode** (đọc/ghi file `demo-data/sport_demo_data.json`), đảm bảo lúc nào cũng chạy được."

🖥️ **MÀN HÌNH:** Chỉ chuột vào ERD theo luồng `CumSan → SanTheThao → DatSan → HoaDon → ThanhToan` và `DungCu → ThueDungCu`.

🎙️ **[THÀNH]:**
> "Luồng dữ liệu xuyên suốt hệ thống: một **cụm sân** gồm nhiều **sân** và **khung giờ giá**; khách hàng **đặt sân** theo khung giờ; có thể **thuê thêm dụng cụ**; cuối buổi hệ thống lập **hóa đơn**, đối trừ cọc và ghi nhận **thanh toán** nhiều đợt; song song đó quản lý **bảo trì** và **thông báo**."

---

## PHẦN 3 — PHẦN C# WINFORMS: GIẢI THÍCH CÁC FILE & SHOW CODE (2:45 – 6:15)

> 🖥️ **MÀN HÌNH:** Mở rộng thư mục `csharp/SportCourtMIS.WinForms/` trong thanh Explorer, chỉ vào từng thư mục/file khi giải thích, rồi mở 3–4 file tiêu biểu.

🎙️ **[THÀNH]:**
> "Đầu tiên, em xin giới thiệu bản **Desktop C# WinForms (.NET 8)**. Toàn bộ mã nguồn nằm trong thư mục `csharp/SportCourtMIS.WinForms/`, tổ chức theo kiến trúc phân lớp OOP rất gọn:"

### 3.1 Vai trò các file & thư mục trong C#

| Thư mục / File | Chức năng chính |
|---|---|
| `SportCourtMIS.sln` & [SportCourtMIS.WinForms.csproj](../csharp/SportCourtMIS.WinForms/SportCourtMIS.WinForms.csproj) | File giải pháp và cấu hình dự án `.NET 8 Windows` — chỉ 11 dòng, **không cần cài thêm gói NuGet ngoài nào**. |
| [Program.cs](../csharp/SportCourtMIS.WinForms/Program.cs) | Điểm khởi chạy `Main()`: tạo `AuthSessionService`, `ApiClient`, `SportAppService`, nạp sẵn dữ liệu Demo vào RAM trên luồng nền rồi chạy vòng lặp `LoginForm` → `MainForm`. |
| `Config/AppConfig.cs` | Lưu cấu hình chế độ `Demo` / `Api`, URL server (`http://localhost:8080`) và đường dẫn file JSON mẫu. |
| `Models/ApiDtos.cs` & `DemoStoreModels.cs` | Khai báo các `record` DTO (`AuthResponse`, `DatSanDto`, `HoaDonDto`...) khớp 100% cấu trúc JSON của Spring Boot Backend. |
| `Repositories/ISportRepository.cs` | **Interface trừu tượng** quy định toàn bộ thao tác dữ liệu (tất cả đều trả về `Task<T>` bất đồng bộ). |
| `Repositories/DemoSportRepository.cs` | Lớp cài đặt cho **Demo Mode**: đọc/ghi file JSON và truy vấn/lọc bằng **LINQ**. |
| `Services/ApiClient.cs` | Lớp cài đặt cho **API Mode**: dùng `HttpClient` + `System.Text.Json`, tự gắn header `Authorization: Bearer <token>`. |
| `Services/AuthSessionService.cs` | Lưu phiên đăng nhập hiện tại (token JWT, họ tên, vai trò `Admin`/`QuanLy`/`KhachHang`). |
| `Services/SportAppService.cs` | Tầng điều phối trung tâm: chọn `_apiRepo` hay `_demoRepo` lúc chạy theo `RunMode` và tính toán các chỉ số KPI/biểu đồ. |
| `Services/ExportService.cs` | Xuất dữ liệu bảng ra file **CSV / Excel**. |
| `Forms/` *(11 file)* | `LoginForm.cs`, `MainForm.cs` và 9 màn hình `UserControl`: `DashboardControl`, `CumSanSanControl`, `KhachHangControl`, `DatSanControl`, `DungCuControl`, `HoaDonThanhToanControl`, `BaoTriThongBaoControl`, `BaoCaoTaiKhoanControl`, `HoSoCaiDatControl`. |
| `Dialogs/SportDialogs.cs` | Tập hợp toàn bộ hộp thoại thêm/sửa dữ liệu (cụm sân, sân, đặt sân, thanh toán, bảo trì...). |
| `Charts/ChartCanvasPanel.cs` | Kế thừa `UserControl`, ghi đè `OnPaint` để **tự vẽ biểu đồ cột/đường/tròn bằng GDI+**. |
| `Components/PaginatedGridPanel.cs` | Component bảng dữ liệu dùng chung có **phân trang 100 dòng/trang**, ô tìm kiếm và bộ lọc. |
| `Themes/` & `Utils/` | `ThemeManager.cs`, `UiTheme.cs` (màu sắc, font, nút chuẩn), `FormatHelper.cs` (tiền tệ/ngày), `InputValidator.cs`, `PasswordHashHelper.cs`. |

### 3.2 Show nhanh 4 đoạn code tiêu biểu bên C#

📂 **CODE mở lần lượt:**
1. [ISportRepository.cs (dòng 8–65)](../csharp/SportCourtMIS.WinForms/Repositories/ISportRepository.cs#L8-L65) & [SportAppService.cs (dòng 10–26)](../csharp/SportCourtMIS.WinForms/Services/SportAppService.cs#L10-L26)
2. [ApiClient.cs (dòng 40–95)](../csharp/SportCourtMIS.WinForms/Services/ApiClient.cs#L40-L95) & [LoginForm.cs (dòng 141–153)](../csharp/SportCourtMIS.WinForms/Forms/LoginForm.cs#L141-L153)
3. [DemoSportRepository.cs — FindAvailableCourtsAsync() (dòng 190–205)](../csharp/SportCourtMIS.WinForms/Repositories/DemoSportRepository.cs#L190-L205)
4. [ChartCanvasPanel.cs — OnPaint() (dòng 75–130)](../csharp/SportCourtMIS.WinForms/Charts/ChartCanvasPanel.cs#L75-L130)

🎙️ **[THÀNH]:**
> "Trong code C#, có 4 điểm nổi bật về OOP và ngôn ngữ:
> - **Tính trừu tượng & đa hình:** `ISportRepository` định nghĩa giao diện chung; `SportAppService` chỉ cần 1 dòng property `Repo => RunMode == Api ? _apiRepo : _demoRepo;` để tự động chuyển nguồn dữ liệu mà các màn hình không cần đổi code.
> - **Bất đồng bộ `async/await`:** trong `LoginForm` và `ApiClient`, việc ping server và gọi REST API chạy bất đồng bộ rất gọn, giao diện không bị treo.
> - **LINQ:** hàm `FindAvailableCourtsAsync` lọc sân sẵn sàng và không trùng lịch bằng chuỗi `.Where(...)` đọc rất trực quan.
> - **Tính kế thừa:** `ChartCanvasPanel` kế thừa `UserControl` và `override OnPaint` để vẽ biểu đồ trực tiếp bằng GDI+ mà không phụ thuộc thư viện ngoài."

---

## PHẦN 4 — PHẦN JAVA (SPRING BOOT BACKEND & JAVA SWING): GIẢI THÍCH CÁC FILE & SHOW CODE (6:15 – 10:15)

> 🖥️ **MÀN HÌNH:** Mở rộng thư mục `java/` (phần Backend) rồi `java/swing-desktop/` (phần Desktop) trong Explorer.

🎙️ **[KHANG]:**
> "Tiếp theo là phần **Java**, gồm hai module: **Spring Boot Backend** nằm ở `java/src/` và ứng dụng **Java Swing Desktop** nằm ở `java/swing-desktop/`."

### 4.1 Vai trò các file trong Spring Boot Backend (`java/`)

| Thư mục / File | Chức năng chính |
|---|---|
| [java/pom.xml](../java/pom.xml) & `Dockerfile` | Khai báo Spring Boot 3.4, Spring Web, Spring Security, Spring Data JPA, SQL Server Driver và đóng gói container Docker. |
| `src/main/resources/application.yml` | Cấu hình cổng `8080`, thông số kết nối SQL Server (`SportCourtMIS`) và khóa ký JWT. |
| `SportCourtMisApplication.java` | Lớp `main` khởi chạy Spring Boot Server. |
| `entity/` & `entity/enums/` | **14 lớp Entity** ánh xạ 1-1 với 14 bảng SQL Server (`CumSan`, `SanTheThao`, `DatSan`, `DungCu`, `HoaDon`...) + các Enum trạng thái (`DbEnumConverters`). |
| `dto/` | Các `record` Request/Response (`AuthDtos`, `BookingDtos`, `BillingDtos`, `CatalogDtos`, `OperationsDtos`) để tách dữ liệu API khỏi Entity DB. |
| `repository/` | 14 interface Spring Data JPA + [BaoCaoRepository.java](../java/src/main/java/vn/sport/mis/repository/BaoCaoRepository.java) chạy trực tiếp các truy vấn MIS (`Q04, Q14, Q15, Q16, Q17, Q20`). |
| `service/` *(6 lớp)* | Chứa toàn bộ luật nghiệp vụ: `AuthService`, `CatalogService`, [DatSanService.java](../java/src/main/java/vn/sport/mis/service/DatSanService.java) (chống trùng lịch + tính giá khung giờ), `DungCuService`, `HoaDonThanhToanService` (đối trừ cọc + thu nhiều đợt), `OperationsAndReportService`. |
| `controller/` *(6 lớp)* | Mở 48 REST API JSON (`/api/auth`, `/api/cum-san`, `/api/dat-san`, `/api/dung-cu`, `/api/hoa-don`, `/api/bao-cao`...). |
| `security/` & `config/` | `JwtTokenProvider`, `JwtAuthFilter`, [SecurityConfig.java](../java/src/main/java/vn/sport/mis/config/SecurityConfig.java) (băm mật khẩu BCrypt + lọc JWT), [DataScopeGuard.java](../java/src/main/java/vn/sport/mis/security/DataScopeGuard.java) (chặn Quản lý/Khách truy cập trái phạm vi), `CorsConfig`, `DataInitializer`. |
| `exception/` | `GlobalExceptionHandler` và 4 lớp lỗi (`BusinessException`, `ConflictException`, `ForbiddenException`, `ResourceNotFoundException`) trả mã HTTP 400/403/404/409 thống nhất. |

### 4.2 Vai trò các file trong Java Swing Desktop (`java/swing-desktop/`)

| Thư mục / File | Chức năng chính |
|---|---|
| [java/swing-desktop/pom.xml](../java/swing-desktop/pom.xml) | Khai báo thư viện giao diện **FlatLaf**, biểu đồ **JFreeChart**, JSON **Jackson** và kiểm thử **JUnit 5**. |
| `app/SportCourtSwingApp.java` | Điểm khởi chạy `main()`: tự scale màn hình HiDPI, nạp sẵn dữ liệu nền bằng `CompletableFuture` rồi mở `LoginFrame`. |
| `config/AppConfig.java` | Quản lý `RunMode` (`API` / `DEMO`), URL API và tự tìm file `sport_demo_data.json`. |
| `models/SportModels.java` | Định nghĩa các lớp dữ liệu phía client (`AuthSession`, `CumSan`, `SanTheThao`, `DatSan`, `HoaDon`...). |
| `repositories/` | [ISportDataRepository.java](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/ISportDataRepository.java) (interface chung), [ApiSportRepository.java](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/ApiSportRepository.java) (`HttpClient` + Jackson), [DemoSportRepository.java](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/DemoSportRepository.java) (Stream API + `synchronized`), `AbstractJsonRepository.java`. |
| `services/SportBusinessService.java` | Chọn `apiRepo` hoặc `demoRepo` theo cấu hình và tổng hợp dữ liệu cho biểu đồ/KPI. |
| `views/` *(12 màn hình)* | `LoginFrame`, `MainFrame`, `DashboardView`, `DatSanHubView`, `CumSanSanView`, `KhachHangView`, `DungCuHubView`, `HoaDonThanhToanView`, `BaoTriThongBaoView`, `BaoCaoThongKeView`, `TaiKhoanPhanQuyenView`, `HoSoCaiDatView`. |
| `dialogs/EntityDialogs.java` | Bộ hộp thoại thêm/sửa dữ liệu dùng chung cho toàn app Swing. |
| `charts/SportChartFactory.java` | Factory dựng biểu đồ doanh thu, cơ cấu loại sân và top dụng cụ bằng **JFreeChart**. |
| `components/`, `controllers/`, `theme/`, `utils/` | `PaginatedTablePanel`, `KpiCardPanel`, `ModernTableModel`, `WrapLayout`, `NavigationController` (chạy nền bằng `SwingWorker`), `ThemeManager` (FlatLaf), `ExportUtils`, `FormatUtils`, `ValidatorUtils`. |

### 4.3 Show nhanh 4 đoạn code tiêu biểu bên Java

📂 **CODE mở lần lượt:**
1. Backend chống trùng lịch: [DatSanService.java (dòng 81–104)](../java/src/main/java/vn/sport/mis/service/DatSanService.java#L81-L104) & [DatSanRepository.java (dòng 16–29)](../java/src/main/java/vn/sport/mis/repository/DatSanRepository.java#L16-L29)
2. Phân quyền Backend: [DataScopeGuard.java (dòng 11–50)](../java/src/main/java/vn/sport/mis/security/DataScopeGuard.java#L11-L50)
3. Đa hình & Stream API bên Swing: [SportBusinessService.java (dòng 16–29)](../java/swing-desktop/src/main/java/vn/sport/desktop/services/SportBusinessService.java#L16-L29) & [DemoSportRepository.java (dòng 168–185)](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/DemoSportRepository.java#L168-L185)
4. Chạy nền & Biểu đồ bên Swing: [LoginFrame.java (dòng 119–138)](../java/swing-desktop/src/main/java/vn/sport/desktop/views/LoginFrame.java#L119-L138) & [SportChartFactory.java (dòng 45–95)](../java/swing-desktop/src/main/java/vn/sport/desktop/charts/SportChartFactory.java#L45-L95)

🎙️ **[KHANG]:**
> "Ở Backend Java, điểm quan trọng nhất là hàm `createBooking` trong `DatSanService`: có `@Transactional` và `findByIdForUpdate` để khoá dòng sân, kết hợp câu truy vấn `d.gioBatDau < :gioKetThuc AND d.gioKetThuc > :gioBatDau` nhằm chặn tuyệt đối đặt trùng giờ kể cả khi hai nhân viên bấm cùng lúc.
>
> Còn ở Java Swing, kiến trúc **đối xứng 1-1 với bản C#**: cùng dùng Interface Repository (`ISportDataRepository`), đa hình ở `SportBusinessService`, lọc sân trống bằng **Stream API**, chạy nền bằng `SwingWorker`, và tận dụng thư viện **FlatLaf + JFreeChart** qua Maven."

---

## PHẦN 5 — SO SÁNH 2 NGÔN NGỮ: VÌ SAO DÙNG C# & VÌ SAO DÙNG JAVA (10:15 – 13:15)

> 🖥️ **MÀN HÌNH:** Mở **Split Editor** (C# bên trái, Java bên phải) lướt nhanh 2 cặp file: `LoginForm.cs` vs `LoginFrame.java` (`async/await` vs `SwingWorker`) và `DemoSportRepository.cs` vs `DemoSportRepository.java` (LINQ vs Stream API), sau đó hiện bảng so sánh.

### 5.1 Vì sao dùng C# (.NET 8 WinForms)?

🎙️ **[THÀNH]:**
> "Nhóm em chọn **C# WinForms** cho bản desktop vì 4 lý do thực tế:
> 1. **Tích hợp gốc với Windows:** Đa số máy quầy lễ tân ở cụm sân thể thao dùng Windows; WinForms chạy mượt, giao diện đúng chuẩn hệ điều hành và đóng gói gọn thành file `.exe`.
> 2. **`async/await` có sẵn trong ngôn ngữ:** gọi API mà không treo giao diện chỉ cần 1 dòng (`btnCreate.Click += async (_, _) => await CreateBookingAsync();`), gọn hơn hẳn việc viết `SwingWorker` bên Java.
> 3. **Cú pháp hiện đại, ngắn gọn:** `record` 1 dòng, property `=>`, LINQ đọc gần giống SQL, và **Nullable Reference Types** bắt lỗi `null` ngay lúc biên dịch.
> 4. **Thư viện chuẩn .NET cực đầy đủ:** `HttpClient`, `System.Text.Json`, GDI+ đều có sẵn — file `.csproj` của nhóm em không cần cài thêm package NuGet nào."

### 5.2 Vì sao dùng Java (Spring Boot + Swing)?

🎙️ **[KHANG]:**
> "Còn nhóm em chọn **Java** cho **Backend** và **bản desktop đa nền tảng** vì 4 lý do:
> 1. **Chạy đa nền tảng trên JVM:** Một file `.jar` chạy được trên cả Windows, macOS và Linux mà không cần sửa code.
> 2. **Spring Boot là chuẩn mực cho Backend doanh nghiệp:** Chỉ với vài annotation (`@RestController`, `@Transactional`, `@Query`), nhóm em có ngay REST API, bảo mật JWT với Spring Security và ánh xạ 14 bảng SQL Server bằng JPA/Hibernate.
> 3. **Hệ sinh thái thư viện Maven rất lớn:** FlatLaf làm đẹp giao diện Swing, JFreeChart dựng biểu đồ nhanh, Jackson xử lý JSON, JUnit 5 kiểm thử tự động.
> 4. **Dùng chung một ngôn ngữ cho Backend và Desktop** giúp đồng nhất model, enum và quy tắc nghiệp vụ."

### 5.3 Bảng so sánh tổng hợp

| Tiêu chí | #️⃣ C# (.NET 8 WinForms) | ☕ Java (Spring Boot + Swing) |
|---|---|---|
| Nền tảng chạy | .NET — WinForms **chỉ Windows** | JVM — **đa nền tảng** (Win/macOS/Linux) |
| Vai trò trong đồ án | Desktop tối ưu cho quầy lễ tân Windows | **Backend REST API** + Desktop đa nền tảng |
| Giao diện | WinForms native, có Designer | Swing + FlatLaf (thư viện ngoài) |
| Xử lý bất đồng bộ | `async / await` + `Task<T>` | `SwingWorker`, `CompletableFuture` |
| Xử lý tập hợp | LINQ (`Where`, `Select`) | Stream API (`filter`, `map`) |
| Khai báo DTO | `record`, property, `init` | `record` (Java 16+) |
| An toàn `null` | Nullable reference types (trình biên dịch kiểm tra) | `Optional<T>` (kiểm tra thủ công) |
| JSON | `System.Text.Json` (có sẵn) | Jackson (thư viện ngoài) |
| Biểu đồ | Tự vẽ GDI+ (`OnPaint`) | JFreeChart (thư viện ngoài) |
| Quản lý thư viện | NuGet (`.csproj`) | Maven (`pom.xml`) |
| Đóng gói | `.exe` (publish self-contained) | `.jar` (cần JRE) |

🎙️ **[KHANG]:**
> "Tóm lại, C# và Java rất gần nhau về tư tưởng OOP nên nhóm em giữ được **cùng một kiến trúc** trên cả hai bản; chọn **Java** vì thế mạnh **Backend Spring Boot & đa nền tảng**, và chọn **C#** vì thế mạnh **ứng dụng Windows & cú pháp hiện đại, ngắn gọn**."

---

## PHẦN 6 — DEMO 20 CÂU TRUY VẤN MIS (13:15 – 15:30)

🖥️ **MÀN HÌNH:** Mở thư mục `database/` giới thiệu nhanh các file (`Schema.sql`, `SeedData.sql`, `VerifyData.sql`, `docker-compose.yml`), sau đó mở [Queries_Q01_Q20.sql](../database/Queries_Q01_Q20.sql) và chạy trực tiếp trong terminal bằng lệnh `.\database\RUN_QUERIES.bat Q06`, `Q14`, `Q20` (hoặc `ALL`) để hiện bảng kết quả thật từ SQL Server.

🎙️ **[THÀNH]:**
> "Ở tầng cơ sở dữ liệu, thư mục `database/` gồm `00_CreateDatabase.sql` tạo DB, `Schema.sql` tạo 14 bảng và ràng buộc, `SeedData.sql` nạp 4.078 bản ghi mẫu 12 tháng, `VerifyData.sql` kiểm chứng toàn vẹn và [Queries_Q01_Q20.sql](../database/Queries_Q01_Q20.sql) chứa **20 câu truy vấn T-SQL cốt lõi**.
>
> Bộ 20 câu truy vấn này bao phủ đầy đủ các nghiệp vụ vận hành và thống kê điều hành MIS của cụm sân, chia đều 10 câu cho mỗi thành viên:"

### Danh sách 20 câu truy vấn cần lướt nhanh & nhấn mạnh câu trọng tâm

- **Nhóm 1 — Đặng Đoàn Minh Khang (`Q01–Q10` — Quản trị, Danh mục & Đặt sân):**
  - `Q01` Danh sách tài khoản & vai trò · `Q02` Tìm khách hàng · `Q03` Bảng giá khung giờ · **`Q04` Tổng hợp tình trạng sân theo cụm (Dashboard)** · `Q05` Danh sách cụm sân & quản lý.
  - ⭐ **`Q06` Tìm sân còn trống theo ngày & khung giờ (chống trùng lịch bằng `NOT EXISTS`)** · `Q07` Lịch đặt sân trong ngày · `Q08` Lượt đặt & tiền cọc 12 tháng · `Q09` Lịch sử đặt theo khách · `Q10` Top 5 sân đặt nhiều nhất.
- **Nhóm 2 — Ngô Đức Thành (`Q11–Q20` — Dụng cụ, Tài chính, Bảo trì & Điều hành):**
  - `Q11` Dụng cụ thuê nhiều & tồn kho · `Q12` Dụng cụ đang thuê chưa trả · `Q13` Dụng cụ hư hỏng & tiền bồi thường dự kiến.
  - ⭐ **`Q14` Doanh thu thực thu đủ 12 tháng bằng CTE** *(đảm bảo tháng chưa có thu vẫn hiện 0 trên biểu đồ)* · ⭐ **`Q15–Q16` Hóa đơn còn công nợ & Hóa đơn quá hạn thanh toán** · `Q17` Cơ cấu doanh thu theo loại khoản thu.
  - `Q18` Phiếu bảo trì chưa xong theo mức ưu tiên · `Q19` Chi phí bảo trì theo tháng · ⭐ **`Q20` Báo cáo tổng hợp điều hành kỳ (Doanh thu – Công nợ – Bảo trì)** bằng 4 CTE kết hợp.

🎙️ **[KHANG]:**
> "6 truy vấn thống kê quan trọng nhất (`Q04, Q14, Q15, Q16, Q17, Q20`) được tích hợp thẳng vào [BaoCaoRepository.java](../java/src/main/java/vn/sport/mis/repository/BaoCaoRepository.java) của Spring Boot để cấp dữ liệu cho Dashboard và trang Báo cáo."

---

## PHẦN 7 — GIỚI THIỆU & DEMO ỨNG DỤNG THỰC TẾ (15:30 – 19:00)

> 🖥️ Chuyển sang quay trực tiếp hai ứng dụng đang chạy (**Java Swing** trước, sau đó **C# WinForms**).

### 7.1 Đăng nhập & Tự động dò chế độ (15:30 – 16:00)
🖥️ Mở cửa sổ Đăng nhập Java Swing → chỉ dòng trạng thái tự kiểm tra `localhost:8080` → bấm **"Admin (Khang)"** → **Đăng nhập**.

🎙️ **[KHANG]:**
> "Khi mở app, hệ thống tự kiểm tra server ở cổng `8080`. Nếu có Backend sẽ vào **API Mode**, ngược lại tự chuyển **Demo Mode** để thao tác ngay trên 4.078 bản ghi mẫu. Em đăng nhập bằng tài khoản `Admin`."

### 7.2 Dashboard tổng quan (16:00 – 16:30)
🖥️ Chỉ các thẻ KPI và 4 biểu đồ trên trang **01. Dashboard**.

🎙️ **[KHANG]:**
> "Dashboard hiển thị nhanh tổng số sân, tình trạng sẵn sàng/bảo trì, doanh thu thực thu 12 tháng, cơ cấu theo loại sân Cầu lông/Pickleball và top dụng cụ thuê nhiều nhất — đúng vai trò hỗ trợ ra quyết định của một hệ thống MIS."

### 7.3 Đặt sân, tìm sân trống & kiểm tra chống trùng giờ (16:30 – 17:20) ⭐
🖥️ Vào **02. Đặt sân & Lịch trống** → chọn cụm, loại sân, ngày, khung giờ → **Tìm sân trống** → chọn 1 sân → **Tạo phiếu đặt** → thử đặt lại đúng sân & khung giờ đó để hiện cảnh báo trùng lịch.

🎙️ **[THÀNH]:**
> "Nhân viên chọn ngày và khung giờ, bấm Tìm sân trống để chỉ hiện các sân hợp lệ. Em tạo một phiếu đặt thành công, sau đó thử đặt trùng lại chính sân và khung giờ đó — hệ thống lập tức chặn và báo *'Sân đã có lịch đặt trùng khung giờ này'*."

### 7.4 Dụng cụ cho thuê & Hóa đơn thanh toán (17:20 – 18:10)
🖥️ Vào **05. Dụng cụ & Cho thuê** (thuê kèm phiếu đặt, trả / báo hư hỏng bồi thường) → sang **06. Hóa đơn & Thanh toán** (lập hóa đơn đối trừ cọc, ghi nhận thanh toán, xem công nợ).

🎙️ **[THÀNH]:**
> "Khi cho thuê dụng cụ, số lượng khả dụng tự giảm; khi trả sẽ cộng lại, còn nếu báo hư hỏng hệ thống tự tính tiền bồi thường cộng vào hóa đơn. Ở mục Hóa đơn, tiền sân, tiền dụng cụ và tiền cọc được tổng hợp tự động và hỗ trợ thanh toán nhiều đợt."

### 7.5 Phân quyền 3 vai trò & Lướt bản C# WinForms (18:10 – 19:00)
🖥️ Đăng xuất → đăng nhập **"Khách (Minh)"** cho thấy menu rút gọn và chỉ xem được phiếu của mình. Sau đó chuyển sang app **C# WinForms**, đăng nhập Admin và lướt nhanh Dashboard → Đặt sân → Hóa đơn → Báo cáo & Phân quyền.

🎙️ **[KHANG]:**
> "Khi đăng nhập bằng tài khoản **Khách hàng**, các mục quản trị bị ẩn và khách chỉ thấy lịch của chính mình. Và đây là bản **C# WinForms** chạy song song — đầy đủ tính năng tương đương bản Java, biểu đồ mượt và bảng phân trang 100 dòng/trang. Khi chạy API Mode, thao tác bên Java sẽ cập nhật ngay bên C#."

---

## PHẦN 8 — KẾT LUẬN (19:00 – 19:45)

🖥️ **MÀN HÌNH:** Đặt 2 cửa sổ app Java Swing và C# WinForms cạnh nhau.

🎙️ **[THÀNH]:**
> "Tổng kết lại, nhóm em đã hoàn thành trọn vẹn đồ án với:
> - CSDL SQL Server **14 bảng**, **4.078 bản ghi mẫu** và **20 câu truy vấn MIS cốt lõi**;
> - **Backend Spring Boot** bảo mật JWT, chống trùng lịch bằng Transaction và kiểm soát phạm vi dữ liệu;
> - **Hai ứng dụng Desktop C# WinForms và Java Swing** chung kiến trúc OOP, hỗ trợ cả API Mode lẫn Demo Mode;
> - Đầy đủ tài liệu báo cáo PDF và mã nguồn lưu trữ trên GitHub.
>
> Hướng phát triển tiếp theo: tích hợp thanh toán VietQR tự động, nhắc lịch qua Zalo/SMS và mở rộng ứng dụng di động cho khách tự đặt sân."

🎙️ **[KHANG]:**
> "Cảm ơn thầy/cô và các bạn đã lắng nghe!"

---

## 📌 Phụ lục — Câu hỏi thầy/cô có thể hỏi & gợi ý trả lời

| Câu hỏi | Gợi ý trả lời |
|---|---|
| Bộ 20 câu truy vấn được thiết kế theo tiêu chí gì? | Chia đều 10 câu cho mỗi thành viên, bao phủ đủ 2 nhóm: tra cứu vận hành hằng ngày (tìm sân trống chống trùng lịch `Q06`, lịch trong ngày `Q07`, dụng cụ chưa trả `Q12`) và báo cáo MIS cho quản lý (doanh thu 12 tháng CTE `Q14`, công nợ quá hạn `Q15–Q16`, tổng hợp điều hành kỳ `Q20`). |
| Sao làm tận 2 bản C# và Java? | Để đối chiếu trực tiếp ưu/nhược điểm hai ngôn ngữ trên cùng một bài toán OOP, đồng thời chứng minh Backend REST API độc lập hoàn toàn với client. |
| Chống đặt trùng khi 2 người bấm cùng lúc? | Dùng `@Transactional` + `findByIdForUpdate` (khoá dòng sân) + điều kiện giao nhau thời gian `GioBatDau < :ketThuc AND GioKetThuc > :batDau`. |
| Mật khẩu lưu thế nào? | Băm bằng **BCrypt** (`BCryptPasswordEncoder` trong `SecurityConfig`), không lưu mật khẩu dạng chữ thường. |
| Demo Mode lưu dữ liệu kiểu gì? | Lưu vào bộ nhớ RAM và ghi ra file JSON cục bộ (`sport_demo_working.json`); Java dùng Jackson + `synchronized`, C# dùng `System.Text.Json` + `File.WriteAllText`. |
| C# WinForms có chạy trên macOS được không? | Bản thân .NET thì đa nền tảng, nhưng **WinForms chỉ chạy trên Windows**; muốn chạy macOS/Linux thì dùng bản Java Swing (hoặc chuyển sang MAUI/Avalonia). |
