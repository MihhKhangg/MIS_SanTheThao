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
| Mở sẵn app Java Swing | `java -jar java\swing-desktop\target\sport-court-swing-1.0.0.jar` |
| Mở sẵn app C# WinForms | `csharp\SportCourtMIS.WinForms\bin\Release\net8.0-windows\SportCourtMIS.WinForms.exe` |
| Mở IDE với thư mục dự án | Mở sẵn thanh **Explorer** bên trái (để giới thiệu cấu trúc file) và dùng **Split Editor** (Java trái, C# phải) khi so sánh code |
| Tăng cỡ chữ IDE | Zoom 130–150% cho người xem đọc được code |
| Tắt thông báo Windows | Focus Assist → Alarms only |
| (Tuỳ chọn) Bật SQL Server + Backend | `cd database` → `docker compose up -d` để demo **API Mode** |

> 💡 **Mẹo quay:** Mỗi phần quay thành 1 clip riêng rồi ghép lại — sai thì chỉ quay lại phần đó.

---

## PHẦN 1 — MỞ ĐẦU (0:00 – 1:00)

🖥️ **MÀN HÌNH:** Slide tiêu đề hoặc file [README.md](../README.md) đang mở.

🎙️ **[KHANG]:**
> "Xin chào thầy/cô và các bạn. Nhóm em gồm Đặng Đoàn Minh Khang và Ngô Đức Thành. Hôm nay nhóm em xin trình bày đề tài **Hệ thống thông tin quản lý cụm sân thể thao cầu lông, pickleball và cho thuê dụng cụ**.
>
> Điểm đặc biệt của đồ án là nhóm em xây dựng **cùng một hệ thống trên hai ngôn ngữ**: một bản **Java Swing** và một bản **C# WinForms**. Cả hai dùng chung một **Backend Spring Boot** và một **cơ sở dữ liệu SQL Server** gồm 14 bảng và **20 câu truy vấn MIS cốt lõi**. Trong video này, nhóm em sẽ giới thiệu kiến trúc, cấu trúc từng file mã nguồn, demo chức năng, show code OOP và so sánh vì sao chọn Java lẫn C#."

---

## PHẦN 2 — KIẾN TRÚC TỔNG THỂ (1:00 – 2:30)

🖥️ **MÀN HÌNH:** Cuộn tới mục **"2. Kiến trúc hệ thống"** và **sơ đồ ERD** trong [README.md](../README.md).

🎙️ **[THÀNH]:**
> "Hệ thống có 3 tầng. Tầng dưới cùng là **SQL Server** với database `SportCourtMIS`, gồm **14 bảng** và hơn **4.000 bản ghi mẫu**. Ở giữa là **REST API viết bằng Spring Boot**, chạy ở cổng 8080, bảo mật bằng **JWT**. Trên cùng là hai ứng dụng desktop: **Java Swing** và **C# WinForms**.
>
> Hai app hỗ trợ **hai chế độ**: **API Mode** — đọc/ghi thẳng xuống SQL Server qua Backend, và **Demo Mode** — khi không có server thì app tự chuyển sang đọc file JSON cục bộ, để lúc nào cũng chạy và demo được."

🖥️ **MÀN HÌNH:** Chỉ chuột vào ERD: `CumSan → SanTheThao → DatSan → HoaDon → ThanhToan`, và `DungCu → ThueDungCu`.

🎙️ **[THÀNH]:**
> "Luồng nghiệp vụ chính: một **cụm sân** có nhiều **sân**; khách hàng **đặt sân** theo khung giờ; trong lúc chơi có thể **thuê dụng cụ** như vợt, bóng; cuối cùng hệ thống lập **hóa đơn** và ghi nhận **thanh toán**. Ngoài ra còn có **bảo trì** và **thông báo**."

---

## PHẦN 3 — GIẢI THÍCH CẤU TRÚC THƯ MỤC & VAI TRÒ CÁC FILE CHÍNH (2:30 – 5:30)

> 🖥️ **MÀN HÌNH:** Mở cây thư mục trong VS Code (thanh Explorer bên trái), lần lượt bấm mở rộng từng thư mục `database/`, `demo-data/`, `java/`, `csharp/`, `report/` khi nói đến phần đó.

🎙️ **[KHANG]:**
> "Trước khi vào demo, em xin giới thiệu nhanh **cấu trúc thư mục và chức năng từng file chính** của dự án để thầy/cô dễ theo dõi cách tổ chức mã nguồn."

### 3.1 Thư mục gốc & bộ script khởi chạy

| File | Vai trò |
|---|---|
| [README.md](../README.md) | Tài liệu hướng dẫn chạy từ A→Z (SQL Server → Backend → Desktop), sơ đồ ERD và danh sách tài khoản mẫu. |
| [Design_SanTheThao_MIS_Khang_Thanh.md](../Design_SanTheThao_MIS_Khang_Thanh.md) | Tài liệu đặc tả thiết kế gốc và phân công nhiệm vụ giữa Khang & Thành. |
| `.gitignore` | Bỏ qua file biên dịch (`target/`, `bin/`, `obj/`, `*.jar`, `*.exe`) và file nháp LaTeX để repo gọn sạch. |
| `RUN_BACKEND.bat` / `.sh` | Script chạy nhanh Spring Boot Backend trên cổng `8080`. |
| `RUN_JAVA_SWING.bat` / `.sh` | Script tự build (nếu chưa có `.jar`) và mở ứng dụng Java Swing. |
| `RUN_CSHARP_WINFORMS.bat` | Script chạy ứng dụng C# WinForms bằng `.NET 8`. |

🎙️ **[KHANG]:**
> "Ở thư mục gốc có `README.md`, tài liệu thiết kế, `.gitignore` và bộ script `RUN_*` để người dùng bấm chạy nhanh từng tầng mà không cần nhớ lệnh dài."

### 3.2 Thư mục `database/` và `demo-data/` (Tầng Dữ liệu)

| File | Vai trò |
|---|---|
| [00_CreateDatabase.sql](../database/00_CreateDatabase.sql) | Tạo mới database `SportCourtMIS` nếu chưa tồn tại. |
| [Schema.sql](../database/Schema.sql) | Tạo **14 bảng**, khóa chính, khóa ngoại, ràng buộc `CHECK`/`UNIQUE` và chỉ mục `INDEX`. |
| [SeedData.sql](../database/SeedData.sql) | Nạp **4.078 bản ghi mẫu** nhất quán trải dài 12 tháng trên cả 14 bảng. |
| [Queries_Q01_Q20.sql](../database/Queries_Q01_Q20.sql) | **20 câu truy vấn T-SQL cốt lõi** (`Q01–Q10` Khang, `Q11–Q20` Thành) phục vụ tra cứu và thống kê MIS. |
| [VerifyData.sql](../database/VerifyData.sql) | Kiểm chứng số dòng từng bảng, đảm bảo không trùng lịch đặt sân và không lệch công nợ. |
| `Setup_All.sql`, `INIT_DB.bat/.sh`, `docker-compose.yml` | Tự động dựng SQL Server + nạp dữ liệu + khởi chạy Backend bằng 1 lệnh Docker hoặc SQLCMD. |
| `demo-data/sport_demo_data.json` | Bản sao 4.078 bản ghi dạng JSON để hai app Desktop chạy **Demo Mode** khi offline. |

🎙️ **[THÀNH]:**
> "Trong `database/`, bọn em tách rõ từng bước: `00_CreateDatabase.sql` tạo DB, `Schema.sql` tạo 14 bảng và ràng buộc, `SeedData.sql` nạp hơn 4.000 dòng dữ liệu 12 tháng, `Queries_Q01_Q20.sql` chứa 20 câu truy vấn cốt lõi, còn `VerifyData.sql` kiểm tra lại tính toàn vẹn. File `docker-compose.yml` gom SQL Server và Backend chạy cùng lúc. Còn `demo-data/sport_demo_data.json` phục vụ Demo Mode khi không bật server."

### 3.3 Thư mục `java/` — Spring Boot Backend (Tầng API & Nghiệp vụ)

| Thư mục / File | Vai trò |
|---|---|
| [java/pom.xml](../java/pom.xml) & `Dockerfile` | Khai báo thư viện Spring Boot 3.4, Spring Security, JPA, SQL Server Driver và cấu hình đóng gói Docker. |
| `src/main/resources/application.yml` | Cấu hình cổng `8080`, chuỗi kết nối SQL Server và khóa bí mật JWT. |
| `SportCourtMisApplication.java` | Điểm khởi chạy (`main`) của Spring Boot Backend. |
| `entity/` & `entity/enums/` | **14 lớp Entity** ánh xạ 1-1 với 14 bảng SQL Server bằng JPA + các Enum trạng thái (`DbEnumConverters`). |
| `dto/` | Các lớp `record` truyền dữ liệu vào/ra API (`AuthDtos`, `BookingDtos`, `BillingDtos`, `CatalogDtos`, `OperationsDtos`), tách biệt khỏi Entity DB. |
| `repository/` | 14 interface Spring Data JPA + [BaoCaoRepository.java](../java/src/main/java/vn/sport/mis/repository/BaoCaoRepository.java) chạy trực tiếp các truy vấn thống kê MIS (`Q04, Q14, Q15, Q16, Q17, Q20`). |
| `service/` | **6 lớp xử lý nghiệp vụ**: `AuthService`, `CatalogService`, [DatSanService.java](../java/src/main/java/vn/sport/mis/service/DatSanService.java) (chống trùng lịch + tính giá), `DungCuService`, `HoaDonThanhToanService` (đối trừ cọc + thu nhiều đợt), `OperationsAndReportService`. |
| `controller/` | **6 REST Controller** (`Auth`, `Catalog`, `DatSan`, `DungCu`, `HoaDonThanhToan`, `OperationsReport`) mở 48 API JSON cho Desktop gọi. |
| `security/` & `config/` | `JwtTokenProvider`, `JwtAuthFilter`, [SecurityConfig.java](../java/src/main/java/vn/sport/mis/config/SecurityConfig.java) (mã hóa BCrypt + lọc JWT), [DataScopeGuard.java](../java/src/main/java/vn/sport/mis/security/DataScopeGuard.java) (chặn truy cập trái cụm sân/vai trò), `CorsConfig`, `DataInitializer`. |
| `exception/` | `GlobalExceptionHandler` và các lỗi chuẩn (`BusinessException`, `ConflictException`, `ForbiddenException`, `ResourceNotFoundException`) trả HTTP 400/403/404/409 rõ ràng. |

🎙️ **[KHANG]:**
> "Backend Java tổ chức đúng chuẩn phân lớp: request đi vào `controller` → qua lớp `security` kiểm tra JWT và quyền → vào `service` xử lý nghiệp vụ trong Transaction → xuống `repository` và `entity` để đọc/ghi SQL Server. Mọi lỗi nghiệp vụ như đặt trùng giờ hay vượt quyền đều qua `GlobalExceptionHandler` trả về thông báo thống nhất."

### 3.4 Thư mục `java/swing-desktop/` — Ứng dụng Desktop Java Swing

| Thư mục / File | Vai trò |
|---|---|
| [java/swing-desktop/pom.xml](../java/swing-desktop/pom.xml) | Khai báo các thư viện giao diện **FlatLaf**, biểu đồ **JFreeChart**, đọc JSON **Jackson** và test **JUnit 5**. |
| `app/SportCourtSwingApp.java` | Điểm khởi chạy app Swing: tự scale HiDPI, nạp sẵn dữ liệu nền vào RAM rồi mở màn hình đăng nhập. |
| `config/AppConfig.java` | Lưu cấu hình chế độ `API` / `DEMO`, URL server và tự dò file `sport_demo_data.json`. |
| `models/SportModels.java` | Định nghĩa các lớp dữ liệu phía client (`AuthSession`, `CumSan`, `SanTheThao`, `DatSan`, `HoaDon`...). |
| `repositories/` | [ISportDataRepository.java](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/ISportDataRepository.java) (interface chung), [ApiSportRepository.java](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/ApiSportRepository.java) (gọi REST API), [DemoSportRepository.java](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/DemoSportRepository.java) (đọc/ghi JSON cục bộ), `AbstractJsonRepository.java`. |
| `services/SportBusinessService.java` | Điều phối chọn `Api` hoặc `Demo` theo chế độ chạy và tổng hợp số liệu KPI/biểu đồ. |
| `views/` | Các màn hình chức năng: `LoginFrame`, `MainFrame`, `DashboardView`, `DatSanHubView`, `CumSanSanView`, `KhachHangView`, `DungCuHubView`, `HoaDonThanhToanView`, `BaoTriThongBaoView`, `BaoCaoThongKeView`, `TaiKhoanPhanQuyenView`, `HoSoCaiDatView`. |
| `dialogs/EntityDialogs.java` | Các hộp thoại thêm/sửa dữ liệu (cụm sân, sân, khách hàng, đặt sân, thanh toán, bảo trì...). |
| `charts/SportChartFactory.java` | Dùng **JFreeChart** dựng các biểu đồ cột doanh thu, biểu đồ tròn cơ cấu sân và top dụng cụ. |
| `components/`, `controllers/`, `theme/`, `utils/` | Bảng phân trang 100 dòng (`PaginatedTablePanel`), thẻ KPI (`KpiCardPanel`), điều hướng bất đồng bộ (`NavigationController`), giao diện FlatLaf (`ThemeManager`), xuất CSV/Excel (`ExportUtils`), kiểm tra đầu vào (`ValidatorUtils`). |

### 3.5 Thư mục `csharp/SportCourtMIS.WinForms/` — Ứng dụng Desktop C# WinForms

| Thư mục / File | Vai trò |
|---|---|
| `SportCourtMIS.sln` & [SportCourtMIS.WinForms.csproj](../csharp/SportCourtMIS.WinForms/SportCourtMIS.WinForms.csproj) | File giải pháp và cấu hình dự án `.NET 8 Windows` (không phụ thuộc bất kỳ gói NuGet ngoài nào). |
| [Program.cs](../csharp/SportCourtMIS.WinForms/Program.cs) | Điểm khởi chạy app C#: khởi tạo `AuthSessionService`, `ApiClient`, `SportAppService`, nạp trước Demo Mode rồi chạy vòng lặp `LoginForm` → `MainForm`. |
| `Config/AppConfig.cs` | Cấu hình `AppRunMode` (`Demo` / `Api`), URL API và đường dẫn dữ liệu. |
| `Models/` | [ApiDtos.cs](../csharp/SportCourtMIS.WinForms/Models/ApiDtos.cs) (các `record` DTO khớp 100% JSON của Spring Boot) và `DemoStoreModels.cs`. |
| `Repositories/` | [ISportRepository.cs](../csharp/SportCourtMIS.WinForms/Repositories/ISportRepository.cs) (interface toàn bộ là `Task<T>` bất đồng bộ) và [DemoSportRepository.cs](../csharp/SportCourtMIS.WinForms/Repositories/DemoSportRepository.cs) (xử lý bằng LINQ). |
| `Services/` | [ApiClient.cs](../csharp/SportCourtMIS.WinForms/Services/ApiClient.cs) (gọi REST API bằng `HttpClient` + `System.Text.Json`), `AuthSessionService.cs` (giữ token & vai trò), [SportAppService.cs](../csharp/SportCourtMIS.WinForms/Services/SportAppService.cs) (chọn Repo + tính KPI), `ExportService.cs` (xuất CSV/Excel). |
| `Forms/` | Màn hình chính và các `UserControl`: `LoginForm`, `MainForm`, `DashboardControl`, `CumSanSanControl`, `KhachHangControl`, `DatSanControl`, `DungCuControl`, `HoaDonThanhToanControl`, `BaoTriThongBaoControl`, `BaoCaoTaiKhoanControl`, `HoSoCaiDatControl`. |
| `Dialogs/SportDialogs.cs` | Bộ hộp thoại nhập liệu chuẩn hóa cho toàn bộ thao tác thêm/sửa. |
| `Charts/ChartCanvasPanel.cs` | Kế thừa `UserControl`, ghi đè `OnPaint` tự vẽ biểu đồ cột/đường/tròn bằng **GDI+** có hiệu ứng mượt. |
| `Components/`, `Themes/`, `Utils/` | `PaginatedGridPanel.cs` (bảng phân trang + tìm kiếm + lọc), `ThemeManager.cs` & `UiTheme.cs` (màu sắc, font, nút chuẩn), `FormatHelper.cs`, `InputValidator.cs`, `PasswordHashHelper.cs`. |

### 3.6 Thư mục `report/` và `screenshots/`

| File | Vai trò |
|---|---|
| `report/BaoCao_MIS_SanTheThao.tex` & `chapters/` | Mã nguồn LaTeX chia thành 8 chương chi tiết (Tổng quan, UML, CSDL 14 bảng, 20 truy vấn MIS, Backend API, Desktop UI, Kiểm thử, Kết luận). |
| [report/BaoCao_MIS_SanTheThao.pdf](BaoCao_MIS_SanTheThao.pdf) | Bản báo cáo PDF hoàn chỉnh đã biên dịch từ LaTeX. |
| `report/KichBan_Video_ThuyetTrinh.md` | Kịch bản thuyết trình video (file này). |
| `screenshots/` | Bộ ảnh chụp giao diện thực tế chèn vào báo cáo. |

🎙️ **[THÀNH]:**
> "Điểm thầy/cô dễ nhận thấy là **cấu trúc thư mục bên Java Swing và bên C# WinForms gần như đối xứng 1-1**: cả hai đều tách `Models`, `Repositories`, `Services`, `Views/Forms`, `Dialogs`, `Charts`, `Components`, `Utils`. Nhờ vậy hai thành viên dễ bảo trì và dễ đối chiếu hai ngôn ngữ."

---

## PHẦN 4 — DEMO CHỨC NĂNG TRÊN APP (5:30 – 10:30)

> Quay demo trên **bản Java Swing**, sau đó lướt nhanh bản C# để cho thấy hai bản có cùng chức năng.

### 4.1 Đăng nhập & tự động dò chế độ (5:30 – 6:30)

🖥️ **MÀN HÌNH:** Cửa sổ Đăng nhập Java Swing. Chỉ vào dòng trạng thái phía dưới.

🎙️ **[KHANG]:**
> "Khi mở app, màn hình đăng nhập **tự động kiểm tra** server ở `localhost:8080`. Nếu có Backend thì báo *'Đã kết nối API Server + SQL Server'*, còn không thì tự chuyển sang **Demo Mode**. Có sẵn 3 nút tài khoản mẫu tương ứng 3 vai trò: **Admin, Quản lý và Khách hàng**."

📂 **CODE (show nhanh):**
- Java: [LoginFrame.java — autoDetectMode() dòng 119–138](../java/swing-desktop/src/main/java/vn/sport/desktop/views/LoginFrame.java#L119-L138)
- C#: [LoginForm.cs — AutoDetectModeAsync() dòng 141–153](../csharp/SportCourtMIS.WinForms/Forms/LoginForm.cs#L141-L153)

🎙️ **[KHANG]:**
> "Việc kiểm tra kết nối chạy **ở luồng nền** để giao diện không bị đứng. Bên Java em dùng `SwingWorker`, bên C# chỉ cần `async/await`. Chỗ này nhóm em sẽ quay lại khi so sánh hai ngôn ngữ."

🖥️ Bấm **"Admin (Khang)"** → **Đăng nhập**.

### 4.2 Dashboard tổng quan (6:30 – 7:15)

🖥️ **MÀN HÌNH:** Trang **01. Dashboard** — các thẻ KPI và biểu đồ.

🎙️ **[KHANG]:**
> "Đây là Dashboard dành cho cấp quản lý: tổng số sân, số sân đang dùng hoặc đang bảo trì, doanh thu 12 tháng, tỉ lệ doanh thu theo loại sân, và top dụng cụ được thuê nhiều nhất. Đây là phần **'MIS'** của hệ thống — chuyển dữ liệu vận hành thành thông tin để ra quyết định."

### 4.3 Đặt sân & tìm sân trống (7:15 – 8:30) ⭐ *chức năng chính*

🖥️ **MÀN HÌNH:** Trang **02. Đặt sân & Lịch trống**. Chọn cụm, loại sân, ngày, giờ → **Tìm sân trống** → chọn sân → **Tạo phiếu đặt**. Sau đó thử đặt **trùng giờ** đó lần nữa để hiện thông báo lỗi.

🎙️ **[THÀNH]:**
> "Đây là nghiệp vụ quan trọng nhất. Nhân viên chọn cụm sân, loại sân, ngày và khung giờ; hệ thống chỉ trả về các sân **còn trống** (truy vấn **Q06**). Khi tạo phiếu, hệ thống kiểm tra nhiều quy tắc: giờ kết thúc phải sau giờ bắt đầu, **tối thiểu 60 phút**, phải nằm trong **giờ mở cửa** của cụm, và **không được trùng lịch**. Em thử đặt trùng giờ — hệ thống báo *'Sân đã có lịch đặt trùng khung giờ này'*."

📂 **CODE:**
- Backend: [DatSanService.java — createBooking() dòng 81–104](../java/src/main/java/vn/sport/mis/service/DatSanService.java#L81-L104)
- Câu truy vấn kiểm tra trùng: [DatSanRepository.java dòng 16–29](../java/src/main/java/vn/sport/mis/repository/DatSanRepository.java#L16-L29)

🎙️ **[THÀNH]** *(bôi đen dòng `d.gioBatDau < :gioKetThuc AND d.gioKetThuc > :gioBatDau`)*:
> "Điều kiện trùng lịch chỉ gói gọn trong một dòng: hai khoảng thời gian giao nhau khi **giờ bắt đầu cũ nhỏ hơn giờ kết thúc mới** và **giờ kết thúc cũ lớn hơn giờ bắt đầu mới**. Phương thức có `@Transactional` và dùng `findByIdForUpdate` để **khoá dòng sân**, tránh trường hợp hai nhân viên đặt cùng một sân cùng lúc."

### 4.4 Dụng cụ & cho thuê (8:30 – 9:10)

🖥️ **MÀN HÌNH:** Trang **05. Dụng cụ & Cho thuê** — danh sách kho, thuê kèm phiếu đặt, trả dụng cụ (Đã trả / Hư hỏng / Mất).

🎙️ **[THÀNH]:**
> "Mỗi cụm sân có kho dụng cụ riêng. Khi cho thuê, **số lượng khả dụng giảm** theo; khi trả thì cộng lại. Nếu dụng cụ bị hỏng hoặc mất, hệ thống tính **phí bồi thường** vào hóa đơn. Hệ thống cũng chặn thuê dụng cụ **khác cụm sân** hoặc **vượt số lượng còn lại**."

### 4.5 Hóa đơn & thanh toán (9:10 – 9:45)

🖥️ **MÀN HÌNH:** Trang **06. Hóa đơn & Thanh toán** → lập hóa đơn từ phiếu đặt → ghi nhận thanh toán.

🎙️ **[KHANG]:**
> "Từ phiếu đặt sân, hệ thống lập hóa đơn gồm **tiền sân, tiền thuê dụng cụ, phụ thu** và **đối trừ tiền cọc**. Có thể thanh toán nhiều lần; trạng thái hóa đơn tự chuyển sang **Đã thanh toán** khi trả đủ. Các báo cáo công nợ và nợ quá hạn tương ứng với truy vấn **Q15, Q16**."

### 4.6 Phân quyền theo vai trò & lướt bản C# WinForms (9:45 – 10:30)

🖥️ **MÀN HÌNH:** Đăng xuất → đăng nhập **"Khách (Minh)"** → cho thấy menu ít mục hơn, chỉ thấy phiếu của mình. Sau đó chuyển sang app C#, click nhanh qua Dashboard → Đặt sân → Hóa đơn → Báo cáo.

🎙️ **[KHANG]:**
> "Hệ thống phân 3 vai trò: **Admin** toàn quyền, **Quản lý** chỉ thấy cụm sân mình phụ trách, **Khách hàng** chỉ thấy và chỉ huỷ được phiếu của chính mình. Ở Backend, lớp [DataScopeGuard.java](../java/src/main/java/vn/sport/mis/security/DataScopeGuard.java#L11-L50) chặn trực tiếp nên gọi API trái phép cũng bị từ chối."

🎙️ **[THÀNH]:**
> "Còn đây là bản **C# WinForms**. Chức năng giống hệt bản Java; khi bật API Mode thì dữ liệu đồng bộ tức thời vì hai app dùng chung một database."

---

## PHẦN 5 — SHOW CODE: CÙNG KIẾN TRÚC OOP TRÊN 2 NGÔN NGỮ (10:30 – 13:30)

> 🖥️ Mở **Split Editor**: Java bên trái, C# bên phải.

### 5.1 Interface Repository — tính trừu tượng (Abstraction)

📂 **CODE:**
- Java: [ISportDataRepository.java](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/ISportDataRepository.java#L12-L68)
- C#: [ISportRepository.cs](../csharp/SportCourtMIS.WinForms/Repositories/ISportRepository.cs#L8-L65)

🎙️ **[KHANG]:**
> "Hai bản dùng **cùng một thiết kế hướng đối tượng**. Đầu tiên là một **interface Repository** gom toàn bộ thao tác dữ liệu. Giao diện **không cần biết** dữ liệu lấy từ API hay file JSON. Khác biệt dễ thấy: bên C# mọi phương thức trả về `Task<...>` — tức là **bất đồng bộ ngay từ thiết kế**."

### 5.2 Hai lớp cài đặt + chọn lúc chạy — tính đa hình (Polymorphism)

📂 **CODE:**
- Java: [SportBusinessService.java dòng 16–29](../java/swing-desktop/src/main/java/vn/sport/desktop/services/SportBusinessService.java#L16-L29)
- C#: [SportAppService.cs dòng 10–26](../csharp/SportCourtMIS.WinForms/Services/SportAppService.cs#L10-L26)

🎙️ **[KHANG]** *(bôi đen dòng chọn repo)*:
> "Interface có hai lớp cài đặt: `Api` gọi REST và `Demo` đọc JSON. Lớp Service chọn một trong hai **lúc chạy** theo chế độ. Đây là **đa hình**: cùng lời gọi tạo phiếu đặt sân nhưng hành vi thay đổi tuỳ đối tượng thật đang gắn."

### 5.3 Xử lý tập hợp — Stream API vs LINQ

📂 **CODE:**
- Java: [DemoSportRepository.java — findAvailableCourts() dòng 168–185](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/DemoSportRepository.java#L168-L185)
- C#: [DemoSportRepository.cs — FindAvailableCourtsAsync() dòng 190–205](../csharp/SportCourtMIS.WinForms/Repositories/DemoSportRepository.cs#L190-L205)

🎙️ **[THÀNH]:**
> "Tìm sân trống ở Demo Mode: Java dùng **Stream API** (`stream().filter(...)`), C# dùng **LINQ** (`.Where(...)`). Ý tưởng giống nhau, nhưng LINQ tích hợp sâu vào ngôn ngữ C# nên đọc rất gần câu truy vấn SQL."

### 5.4 Gọi API + JWT và Biểu đồ

📂 **CODE:**
- API Client: [ApiSportRepository.java dòng 25–40](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/ApiSportRepository.java#L25-L40) vs [ApiClient.cs dòng 40–95](../csharp/SportCourtMIS.WinForms/Services/ApiClient.cs#L40-L95)
- Biểu đồ: [SportChartFactory.java dòng 45–95](../java/swing-desktop/src/main/java/vn/sport/desktop/charts/SportChartFactory.java#L45-L95) vs [ChartCanvasPanel.cs dòng 75–130](../csharp/SportCourtMIS.WinForms/Charts/ChartCanvasPanel.cs#L75-L130)

🎙️ **[THÀNH]:**
> "Cả hai đều tự gắn header `Authorization: Bearer <token>`. Java dùng thư viện **Jackson** cho JSON và **JFreeChart** cho biểu đồ; còn C# có sẵn `System.Text.Json` và tự **kế thừa `UserControl`, override `OnPaint`** để vẽ biểu đồ bằng GDI+, không cần thêm thư viện ngoài nào."

---

## PHẦN 6 — SO SÁNH JAVA vs C# — VÌ SAO DÙNG MỖI NGÔN NGỮ (13:30 – 16:30)

### 6.1 Vì sao dùng JAVA?

🖥️ **MÀN HÌNH:** Mở [java/pom.xml](../java/pom.xml), [java/swing-desktop/pom.xml](../java/swing-desktop/pom.xml) và [DatSanController.java dòng 16–56](../java/src/main/java/vn/sport/mis/controller/DatSanController.java#L16-L56).

🎙️ **[THÀNH]:**
> "Nhóm em chọn **Java** cho **Backend** và **bản desktop đa nền tảng** vì 4 lý do:
> 1. **Chạy đa nền tảng trên JVM:** một file `.jar` chạy được trên Windows, macOS và Linux mà không cần sửa code.
> 2. **Spring Boot rất mạnh cho Backend doanh nghiệp:** dùng `@RestController`, `@Transactional`, `@Query`, Spring Security + JWT và JPA/Hibernate ánh xạ 14 bảng cực nhanh.
> 3. **Hệ sinh thái Maven phong phú:** FlatLaf, JFreeChart, Jackson, JUnit 5.
> 4. **Đồng nhất ngôn ngữ** giữa Backend và Desktop giúp đối chiếu model, enum và quy tắc nghiệp vụ dễ dàng."

### 6.2 Vì sao dùng C#?

🖥️ **MÀN HÌNH:** Mở [SportCourtMIS.WinForms.csproj](../csharp/SportCourtMIS.WinForms/SportCourtMIS.WinForms.csproj), [DatSanControl.cs dòng 57–58](../csharp/SportCourtMIS.WinForms/Forms/DatSanControl.cs#L57-L58) và [ApiDtos.cs dòng 19–30](../csharp/SportCourtMIS.WinForms/Models/ApiDtos.cs#L19-L30).

🎙️ **[KHANG]:**
> "Còn bản desktop thứ hai nhóm em chọn **C# (.NET 8 WinForms)** vì:
> 1. **Tích hợp gốc với Windows:** máy lễ tân sân thể thao đa số dùng Windows; WinForms chạy mượt, giao diện đúng chuẩn và đóng gói gọn thành file `.exe`.
> 2. **`async/await` có sẵn trong ngôn ngữ:** gọi API không treo giao diện chỉ cần 1 dòng (`btnCreate.Click += async (_, _) => await CreateBookingAsync();`), gọn hơn `SwingWorker` bên Java.
> 3. **Cú pháp hiện đại, ngắn gọn:** `record` 1 dòng, property `=>`, LINQ và Nullable Reference Types kiểm tra lỗi `null` ngay lúc biên dịch.
> 4. **Thư viện chuẩn .NET rất đầy đủ:** `HttpClient`, `System.Text.Json`, GDI+ có sẵn — file `.csproj` không cần cài thêm package NuGet nào."

### 6.3 Bảng so sánh tổng hợp

| Tiêu chí | ☕ Java (Swing + Spring Boot) | #️⃣ C# (.NET 8 WinForms) |
|---|---|---|
| Nền tảng chạy | JVM — **đa nền tảng** (Win/macOS/Linux) | .NET — WinForms **chỉ Windows** |
| Vai trò trong đồ án | **Backend REST API** + Desktop | Desktop tối ưu cho quầy lễ tân Windows |
| Giao diện | Swing + FlatLaf (cần thư viện) | WinForms native, có Designer |
| Xử lý bất đồng bộ | `SwingWorker`, `CompletableFuture` | `async / await` + `Task<T>` |
| Xử lý tập hợp | Stream API (`filter`, `map`) | LINQ (`Where`, `Select`) |
| Khai báo DTO | `record` (Java 16+) | `record`, property, `init` |
| An toàn `null` | `Optional<T>` (thủ công) | Nullable reference types (trình biên dịch kiểm tra) |
| JSON | Jackson (thư viện ngoài) | `System.Text.Json` (có sẵn) |
| Biểu đồ | JFreeChart | Tự vẽ GDI+ (`OnPaint`) |
| Quản lý thư viện | Maven (`pom.xml`) | NuGet (`.csproj`) |
| Đóng gói | `.jar` (cần JRE) | `.exe` (publish self-contained) |

---

## PHẦN 7 — CƠ SỞ DỮ LIỆU & 20 CÂU TRUY VẤN MIS CỐT LÕI (16:30 – 18:00)

🖥️ **MÀN HÌNH:** Mở [Queries_Q01_Q20.sql](../database/Queries_Q01_Q20.sql) và [BaoCaoRepository.java dòng 50–90 (Q14 doanh thu 12 tháng)](../java/src/main/java/vn/sport/mis/repository/BaoCaoRepository.java#L50-L90).

🎙️ **[KHANG]:**
> "Phần cơ sở dữ liệu gồm **20 câu truy vấn T-SQL cốt lõi**, đã tinh gọn từ 30 câu ban đầu bằng cách **loại bỏ 10 câu trùng lặp hoặc ít giá trị thực tế** (như lọc riêng quản lý, thống kê theo giới tính, top khung giờ đắt nhất...).
>
> 20 câu còn lại chia đều hai thành viên:
> - Em phụ trách **Q01–Q10**: quản trị tài khoản, tra cứu khách hàng, bảng giá khung giờ, tổng hợp tình trạng sân theo cụm (`Q04`), tìm sân trống chống trùng lịch (`Q06`), lịch trong ngày (`Q07`), lượt đặt theo tháng (`Q08`), lịch sử khách hàng (`Q09`) và top 5 sân đặt nhiều nhất (`Q10`).
> - Bạn Thành phụ trách **Q11–Q20**: tồn kho & thuê dụng cụ (`Q11–Q13`), doanh thu thực thu đủ 12 tháng bằng CTE (`Q14`), công nợ & hóa đơn quá hạn (`Q15–Q16`), cơ cấu khoản thu (`Q17`), bảo trì ưu tiên & chi phí bảo trì (`Q18–Q19`), và báo cáo điều hành tổng hợp kỳ (`Q20`)."

---

## PHẦN 8 — KẾT LUẬN (18:00 – 19:00)

🖥️ **MÀN HÌNH:** Hai app Java và C# đặt cạnh nhau trên màn hình.

🎙️ **[THÀNH]:**
> "Tổng kết lại, nhóm em đã hoàn thành:
> - Cơ sở dữ liệu **14 bảng**, hơn **4.000 bản ghi**, **20 truy vấn MIS cốt lõi**;
> - **Backend Spring Boot** có JWT và phân quyền 3 vai trò;
> - **Hai ứng dụng desktop** Java Swing và C# WinForms với cùng kiến trúc OOP và cùng chức năng;
> - Cơ chế **tự động chuyển API Mode / Demo Mode** để luôn chạy được.
>
> Hướng phát triển: thêm thanh toán QR tự động, nhắc lịch qua SMS/Zalo, và ứng dụng di động cho khách tự đặt sân."

🎙️ **[KHANG]:**
> "Cảm ơn thầy/cô và các bạn đã theo dõi!"

---

## 📌 Phụ lục — Câu hỏi thầy/cô có thể hỏi & gợi ý trả lời

| Câu hỏi | Gợi ý trả lời |
|---|---|
| Sao rút gọn còn 20 truy vấn? | Bỏ 10 câu trùng lặp hoặc ít giá trị thực tế (ví dụ đếm sân theo loại đã gộp vào Q04, lọc quản lý đã có ở Q01, thống kê giới tính không cần cho vận hành), giữ lại đúng 20 câu phục vụ trực tiếp vận hành và báo cáo MIS. |
| Sao không làm 1 bản Desktop cho gọn? | Để so sánh 2 ngôn ngữ trên cùng một bài toán; đồng thời chứng minh Backend REST độc lập với client — client viết bằng gì cũng dùng được. |
| Chống đặt trùng khi 2 người bấm cùng lúc? | `@Transactional` + `findByIdForUpdate` (khoá dòng sân) + truy vấn `existsOverlappingBooking` kiểm tra giao nhau của khoảng thời gian (`GioBatDau < :ketThuc AND GioKetThuc > :batDau`). |
| Mật khẩu lưu thế nào? | Lưu **hash BCrypt** (`PasswordEncoder` trong `SecurityConfig`), không lưu mật khẩu gốc. |
| Demo Mode có ghi được không? | Có — ghi vào bộ nhớ rồi lưu ra file JSON cục bộ (Java: Jackson `writeValue`, C#: `File.WriteAllText`). Bên Java các phương thức ghi có `synchronized` để an toàn luồng. |
| Java có `async/await` không? | Không có từ khoá này; dùng `CompletableFuture`, `SwingWorker`, hoặc Virtual Threads (Java 21). |
| C# chạy trên macOS được không? | Bản thân .NET thì được, nhưng **WinForms chỉ chạy trên Windows**; muốn đa nền tảng phải dùng MAUI/Avalonia. |
