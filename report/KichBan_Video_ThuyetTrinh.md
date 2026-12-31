# 🎬 KỊCH BẢN VIDEO THUYẾT TRÌNH — MIS Quản lý Cụm Sân Thể thao & Cho thuê Dụng cụ

**Nhóm:** Đặng Đoàn Minh Khang (25110227) · Ngô Đức Thành (25110335)  
**Ngày báo cáo:** Thứ Bảy, 02/01/2027  
**Repository:** https://github.com/MihhKhangg/MIS_SanTheThao  
**Thời lượng dự kiến:** 18–22 phút  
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

## PHẦN 1 — Ý TƯỞNG, BÀI TOÁN THỰC TẾ & PHẠM VI BÁO CÁO (0:00 – 2:30)

🖥️ **MÀN HÌNH:** Mở [Design_SanTheThao_MIS_Khang_Thanh.md](../Design_SanTheThao_MIS_Khang_Thanh.md) (bảng thông tin chung, Phần 1.1–1.3 & Phần 7.1) hoặc slide mở đầu.

### 1.1 Lời chào & Bối cảnh bài toán thực tế (0:00 – 1:10)

🎙️ **[KHANG]:**
> "Xin chào thầy/cô và các bạn. Nhóm em gồm Đặng Đoàn Minh Khang (MSSV `25110227`) và Ngô Đức Thành (MSSV `25110335`). Hôm nay, Thứ Bảy ngày 02/01/2027, nhóm em xin trình bày đồ án môn học **Hệ thống thông tin quản lý cụm sân thể thao (Cầu lông / Pickleball) và cho thuê dụng cụ**.
>
> **Ý tưởng đề tài xuất phát từ bài toán thực tế rất quen thuộc:** phong trào chơi Cầu lông và Pickleball hiện nay phát triển rất mạnh. Nhiều đơn vị sở hữu cùng lúc nhiều cụm sân, mỗi cụm có nhiều sân và kinh doanh kèm dịch vụ cho thuê vợt, giày, bóng, phụ kiện — nhưng đa số vẫn ghi lịch bằng sổ giấy, Excel rời rạc hoặc nhắn tin Zalo. Cách làm thủ công này gây ra **5 bất cập lớn**:
> 1. **Trùng lịch đặt sân (Double-booking):** nhất là vào khung giờ vàng 17h–22h, hai nhân viên ghi nhận riêng lẻ dễ đặt trùng một sân cho hai khách khác nhau.
> 2. **Nhầm lẫn bảng giá:** giá sân Cầu lông và Pickleball khác nhau, lại thay đổi theo *giờ thường*, *giờ vàng* và *cuối tuần* — nếu khách chơi vắt ngang nhiều khung giờ thì tính nhẩm rất dễ sai.
> 3. **Thất thoát kho dụng cụ cho thuê:** không biết chính xác còn bao nhiêu vợt/giày khả dụng tại từng cụm, dễ quên thu hồi khi khách về hoặc không tính được phí bồi thường khi khách làm hỏng, mất.
> 4. **Khó đối soát tiền cọc và công nợ:** khách thường cọc trước một phần rồi cuối buổi trả nốt bằng nhiều hình thức (tiền mặt, chuyển khoản, ví điện tử), dễ dẫn đến tính trùng tiền cọc hoặc sót nợ quá hạn.
> 5. **Thiếu số liệu quản trị (MIS):** chủ chuỗi sân không nắm được công suất từng cụm, doanh thu thực thu 12 tháng, tỷ trọng giữa tiền sân với dịch vụ cho thuê, hay chi phí bảo trì để ra quyết định mở rộng sân hay điều chỉnh bảng giá."

### 1.2 Mục tiêu, phân quyền & phạm vi buổi báo cáo (1:10 – 2:30)

🖥️ **MÀN HÌNH:** Lướt nhanh bảng **3 vai trò** (Mục 1.3), **12 phân hệ** (Mục 1.4) và **Phần 7.1** trong [Design_SanTheThao_MIS_Khang_Thanh.md](../Design_SanTheThao_MIS_Khang_Thanh.md).

🎙️ **[KHANG]:**
> "Từ thực tế đó, nhóm em đặt mục tiêu xây dựng hệ thống MIS giải quyết trọn vẹn vòng đời nghiệp vụ với **3 nguyên tắc cốt lõi**:
> - **Chống trùng lịch & lưu vết giá (Snapshot):** chốt tiền sân và đơn giá thuê ngay lúc giao dịch để sau này có sửa bảng giá cũng không làm sai lịch sử.
> - **Phân biệt rạch ròi Tiền cọc – Doanh thu thực thu – Công nợ:** doanh thu MIS tính theo dòng tiền thực thu trên bảng `ThanhToan`, còn tiền cọc được đối trừ như đợt thanh toán đầu tiên của hóa đơn.
> - **Phân quyền 3 vai trò gắn với phạm vi dữ liệu:** `Admin` toàn quyền toàn chuỗi; `QuanLy` chỉ thao tác đúng cụm sân mình phụ trách (`CumSan.MaQuanLy`); `KhachHang` chỉ tìm sân trống, đặt sân và xem hóa đơn của chính mình.
>
> **Về quy mô đồ án**, nhóm em hoàn thiện xuyên suốt từ thiết kế đến cài đặt thực tế:
> - Chuẩn hóa **14 thực thể**, lược đồ **ERD & mô hình quan hệ (RR)**, đặc tả **12 phân hệ với 20 chức năng (`F01–F20`)** và sơ đồ tuần tự;
> - Xây dựng **kiến trúc 3 tầng** (SQL Server + Java Spring Boot + song song 2 app Desktop **C# WinForms** và **Java Swing**);
> - Hoàn thiện và chạy kiểm chứng **20 câu truy vấn T-SQL (`Q01–Q20`)**, chia đều **10 câu mỗi thành viên** (em phụ trách `Q01–Q10`, bạn Thành phụ trách `Q11–Q20`)."

---

## PHẦN 2 — KIẾN TRÚC TỔNG THỂ & MÔ HÌNH 14 THỰC THỂ (2:30 – 4:30)

### 2.1 Kiến trúc 3 tầng & cơ chế Dual-Mode (2:30 – 3:30)

🖥️ **MÀN HÌNH:** Mở [README.md](../README.md) (chế độ Preview) tại mục **"2. Kiến trúc hệ thống"**.

🎙️ **[THÀNH]:**
> "Tiếp theo em xin trình bày **kiến trúc tổng thể** của hệ thống. Nhóm em thiết kế theo mô hình **Client–Server 3 tầng tách biệt**:
> - **Tầng 1 — Cơ sở dữ liệu (SQL Server):** lưu database `SportCourtMIS` với **14 bảng**, đầy đủ khóa chính, khóa ngoại, ràng buộc `CHECK`/`UNIQUE`, chỉ mục tối ưu và **4.078 bản ghi mẫu** trải dài đủ 12 tháng.
> - **Tầng 2 — Backend nghiệp vụ (Java Spring Boot, cổng `8080`):** đóng vai trò trung tâm xử lý toàn bộ luật nghiệp vụ trong Transaction (khóa sân chống trùng giờ, trừ/hoàn kho dụng cụ, đối trừ cọc), bảo mật bằng **JWT + BCrypt** và phơi bày **48 REST API** chuẩn JSON. Nhờ tách Backend độc lập, cả hai ứng dụng Desktop — và sau này nếu làm thêm Web hay Mobile — đều dùng chung một nguồn dữ liệu và một bộ quy tắc nghiệp vụ.
> - **Tầng 3 — Ứng dụng Desktop (C# WinForms & Java Swing):** hai client độc lập phục vụ nhân viên quầy lễ tân, quản lý cụm và khách hàng.
>
> Điểm cộng về mặt triển khai là **cơ chế Dual-Mode tự động**: khi mở màn hình đăng nhập, app tự ping `http://localhost:8080/api/health`. Nếu Backend và SQL Server đang bật thì tự vào **API Mode** (đọc/ghi dữ liệu thật trên SQL Server); nếu chạy offline chưa bật server thì tự chuyển sang **Demo Mode** dùng bộ JSON cục bộ `demo-data/sport_demo_data.json` đủ 4.078 bản ghi để luôn vận hành và trình diễn mượt mà."

### 2.2 Mô hình 14 thực thể trên sơ đồ ERD & luồng nghiệp vụ (3:30 – 4:30)

🖥️ **MÀN HÌNH:** Cuộn xuống mục **"3. Sơ đồ ERD (14 thực thể)"** trong [README.md](../README.md) (đã render sơ đồ Mermaid), rê chuột theo từng cụm bảng khi nói.

🎙️ **[THÀNH]:**
> "Để dễ theo dõi, **14 thực thể** trong sơ đồ ERD được chia thành **4 nhóm logic**:
> 1. **Nhóm Quản trị & Danh mục (6 bảng):** `VaiTro`, `NguoiDung`, `CumSan`, `SanTheThao`, `KhungGioGia` và `KhachHang` — định nghĩa ai dùng hệ thống, có những cụm sân/sân nào và bảng giá theo khung giờ ra sao.
> 2. **Nhóm Đặt sân & Cho thuê dụng cụ (3 bảng):** `DatSan`, `DungCu`, `ThueDungCu` — trung tâm vận hành hằng ngày tại quầy.
> 3. **Nhóm Tài chính & Công nợ (3 bảng):** `HoaDon` (gắn 1–1 với `DatSan`), `ChiTietHoaDon` (tách rõ tiền sân, thuê dụng cụ, bồi thường, phụ thu) và `ThanhToan` (quan hệ 1–N với `HoaDon` để hỗ trợ trả nhiều đợt và cấp mã biên lai riêng).
> 4. **Nhóm Vận hành & Điều hành (2 bảng):** `BaoTriSan` (theo dõi sự cố sân hoặc dụng cụ theo mức ưu tiên và chi phí) và `ThongBao` (gửi thông báo toàn hệ thống, theo cụm hoặc riêng khách hàng).
>
> Nhìn theo một vòng đời khách hàng thực tế: một **cụm sân** quản lý nhiều **sân** và **khung giờ giá** → khách hàng **đặt sân** theo khung giờ (chốt tiền sân và tiền cọc) → trong lúc chơi có thể **thuê dụng cụ** (trừ tồn kho khả dụng, nếu hỏng thì ghi nhận bồi thường) → cuối buổi lập **hóa đơn** gom toàn bộ khoản thu, đối trừ tiền cọc và ghi nhận **thanh toán**."

---

## PHẦN 3 — PHẦN C# WINFORMS: GIẢI THÍCH CÁC FILE & SHOW CODE (4:30 – 8:00)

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

## PHẦN 4 — PHẦN JAVA (SPRING BOOT BACKEND & JAVA SWING): GIẢI THÍCH CÁC FILE & SHOW CODE (8:00 – 12:00)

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

## PHẦN 5 — SO SÁNH 2 NGÔN NGỮ: VÌ SAO DÙNG C# & VÌ SAO DÙNG JAVA (12:00 – 15:00)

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

## PHẦN 6 — DEMO 20 CÂU TRUY VẤN MIS (15:00 – 17:15)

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
> "Toàn bộ 20 câu T-SQL và script `CREATE TABLE` / `INSERT INTO` đều đã được **đối chiếu khớp 100% tên bảng, tên cột và kiểu dữ liệu** với mô hình 14 thực thể, đồng thời **thực thi kiểm chứng thực tế trên SQL Server** với các trường hợp biên như: cụm sân chưa có sân vẫn hiện `0` (`Q04`), đặt sân sát mép `18:00–20:00` và `20:00–21:00` không báo trùng (`Q06`), tháng chưa có giao dịch vẫn hiện đủ 12 tháng với doanh thu `0` (`Q14`), và tách 3 CTE độc lập tránh lỗi nhân chéo dữ liệu (`Q20`).
>
> 6 truy vấn thống kê quan trọng nhất (`Q04, Q14, Q15, Q16, Q17, Q20`) được tích hợp thẳng vào [BaoCaoRepository.java](../java/src/main/java/vn/sport/mis/repository/BaoCaoRepository.java) của Spring Boot để cấp dữ liệu cho Dashboard và trang Báo cáo."

---

## PHẦN 7 — GIỚI THIỆU & DEMO ỨNG DỤNG THỰC TẾ (17:15 – 20:45)

> 🖥️ Chuyển sang quay trực tiếp hai ứng dụng đang chạy (**Java Swing** trước, sau đó **C# WinForms**).

### 7.1 Đăng nhập & Tự động dò chế độ (17:15 – 17:45)
🖥️ Mở cửa sổ Đăng nhập Java Swing → chỉ dòng trạng thái tự kiểm tra `localhost:8080` → bấm **"Admin (Khang)"** → **Đăng nhập**.

🎙️ **[KHANG]:**
> "Khi mở app, hệ thống tự kiểm tra server ở cổng `8080`. Nếu có Backend sẽ vào **API Mode**, ngược lại tự chuyển **Demo Mode** để thao tác ngay trên 4.078 bản ghi mẫu. Em đăng nhập bằng tài khoản `Admin`."

### 7.2 Dashboard tổng quan (17:45 – 18:15)
🖥️ Chỉ các thẻ KPI và 4 biểu đồ trên trang **01. Dashboard**.

🎙️ **[KHANG]:**
> "Dashboard hiển thị nhanh tổng số sân, tình trạng sẵn sàng/bảo trì, doanh thu thực thu 12 tháng, cơ cấu theo loại sân Cầu lông/Pickleball và top dụng cụ thuê nhiều nhất — đúng vai trò hỗ trợ ra quyết định của một hệ thống MIS."

### 7.3 Đặt sân, tìm sân trống & kiểm tra chống trùng giờ (18:15 – 19:05) ⭐
🖥️ Vào **02. Đặt sân & Lịch trống** → chọn cụm, loại sân, ngày, khung giờ → **Tìm sân trống** → chọn 1 sân → **Tạo phiếu đặt** → thử đặt lại đúng sân & khung giờ đó để hiện cảnh báo trùng lịch.

🎙️ **[THÀNH]:**
> "Nhân viên chọn ngày và khung giờ, bấm Tìm sân trống để chỉ hiện các sân hợp lệ. Em tạo một phiếu đặt thành công, sau đó thử đặt trùng lại chính sân và khung giờ đó — hệ thống lập tức chặn và báo *'Sân đã có lịch đặt trùng khung giờ này'*."

### 7.4 Dụng cụ cho thuê & Hóa đơn thanh toán (19:05 – 19:55)
🖥️ Vào **05. Dụng cụ & Cho thuê** (thuê kèm phiếu đặt, trả / báo hư hỏng bồi thường) → sang **06. Hóa đơn & Thanh toán** (lập hóa đơn đối trừ cọc, ghi nhận thanh toán, xem công nợ).

🎙️ **[THÀNH]:**
> "Khi cho thuê dụng cụ, số lượng khả dụng tự giảm; khi trả sẽ cộng lại, còn nếu báo hư hỏng hệ thống tự tính tiền bồi thường cộng vào hóa đơn. Ở mục Hóa đơn, tiền sân, tiền dụng cụ và tiền cọc được tổng hợp tự động và hỗ trợ thanh toán nhiều đợt."

### 7.5 Phân quyền 3 vai trò & Lướt bản C# WinForms (19:55 – 20:45)
🖥️ Đăng xuất → đăng nhập **"Khách (Minh)"** cho thấy menu rút gọn và chỉ xem được phiếu của mình. Sau đó chuyển sang app **C# WinForms**, đăng nhập Admin và lướt nhanh Dashboard → Đặt sân → Hóa đơn → Báo cáo & Phân quyền.

🎙️ **[KHANG]:**
> "Khi đăng nhập bằng tài khoản **Khách hàng**, các mục quản trị bị ẩn và khách chỉ thấy lịch của chính mình. Và đây là bản **C# WinForms** chạy song song — đầy đủ tính năng tương đương bản Java, biểu đồ mượt và bảng phân trang 100 dòng/trang. Khi chạy API Mode, thao tác bên Java sẽ cập nhật ngay bên C#."

---

## PHẦN 8 — KẾT LUẬN (20:45 – 21:30)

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
