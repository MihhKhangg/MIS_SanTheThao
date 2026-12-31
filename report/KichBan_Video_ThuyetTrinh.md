# 🎬 KỊCH BẢN VIDEO THUYẾT TRÌNH — MIS Quản lý Cụm Sân Thể thao & Cho thuê Dụng cụ

**Nhóm:** Đặng Đoàn Minh Khang (25110227) · Ngô Đức Thành (25110335)
**Thời lượng dự kiến:** 15–18 phút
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
| Mở IDE với 2 thư mục `java/` và `csharp/` | Dùng chế độ **Split Editor** (Java bên trái, C# bên phải) để so sánh |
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
> Điểm đặc biệt của đồ án là nhóm em xây dựng **cùng một hệ thống trên hai ngôn ngữ**: một bản **Java Swing** và một bản **C# WinForms**. Cả hai dùng chung một **Backend Spring Boot** và một **cơ sở dữ liệu SQL Server**. Cuối video, nhóm em sẽ so sánh vì sao chọn Java cho phần này và C# cho phần kia."

---

## PHẦN 2 — KIẾN TRÚC TỔNG THỂ (1:00 – 2:30)

🖥️ **MÀN HÌNH:** Cuộn tới mục **"2. Kiến trúc hệ thống"** và **sơ đồ ERD** trong [README.md](../README.md).

🎙️ **[THÀNH]:**
> "Hệ thống có 3 tầng. Tầng dưới cùng là **SQL Server** với database `SportCourtMIS`, gồm **14 bảng** và hơn **4.000 bản ghi mẫu**. Ở giữa là **REST API viết bằng Spring Boot**, chạy ở cổng 8080, bảo mật bằng **JWT**. Trên cùng là hai ứng dụng desktop: **Java Swing** và **C# WinForms**.
>
> Hai app có thể chạy theo hai chế độ: **API Mode** — đọc/ghi thẳng xuống SQL Server qua Backend, và **Demo Mode** — khi không có server thì app tự chuyển sang đọc file JSON cục bộ, để lúc nào cũng demo được."

🖥️ **MÀN HÌNH:** Chỉ chuột vào ERD: `CumSan → SanTheThao → DatSan → HoaDon → ThanhToan`, và `DungCu → ThueDungCu`.

🎙️ **[THÀNH]:**
> "Luồng nghiệp vụ chính: một **cụm sân** có nhiều **sân**; khách hàng **đặt sân** theo khung giờ; trong lúc chơi có thể **thuê dụng cụ** như vợt, bóng; cuối cùng hệ thống lập **hóa đơn** và ghi nhận **thanh toán**. Ngoài ra còn có **bảo trì** và **thông báo**."

---

## PHẦN 3 — DEMO CHỨC NĂNG TRÊN APP (2:30 – 7:30)

> Quay demo trên **bản Java Swing**, sau đó lướt nhanh bản C# để cho thấy hai bản có cùng chức năng.

### 3.1 Đăng nhập & tự động dò chế độ (2:30 – 3:30)

🖥️ **MÀN HÌNH:** Cửa sổ Đăng nhập Java Swing. Chỉ vào dòng trạng thái phía dưới.

🎙️ **[KHANG]:**
> "Khi mở app, màn hình đăng nhập **tự động kiểm tra** server ở `localhost:8080`. Nếu có Backend thì báo *'Đã kết nối API Server + SQL Server'*, còn không thì tự chuyển sang **Demo Mode**. Có sẵn 3 nút tài khoản mẫu tương ứng 3 vai trò: **Admin, Quản lý và Khách hàng**."

📂 **CODE (show nhanh):**
- Java: [LoginFrame.java — autoDetectMode() dòng 119–138](../java/swing-desktop/src/main/java/vn/sport/desktop/views/LoginFrame.java#L119-L138)
- C#: [LoginForm.cs — AutoDetectModeAsync() dòng 141–153](../csharp/SportCourtMIS.WinForms/Forms/LoginForm.cs#L141-L153)

🎙️ **[KHANG]:**
> "Việc kiểm tra kết nối chạy **ở luồng nền** để giao diện không bị đứng. Bên Java em dùng `SwingWorker`, bên C# chỉ cần `async/await`. Chỗ này nhóm em sẽ quay lại khi so sánh hai ngôn ngữ."

🖥️ Bấm **"Admin (Khang)"** → **Đăng nhập**.

### 3.2 Dashboard tổng quan (3:30 – 4:15)

🖥️ **MÀN HÌNH:** Trang **01. Dashboard** — các thẻ KPI và biểu đồ.

🎙️ **[KHANG]:**
> "Đây là Dashboard dành cho cấp quản lý: tổng số sân, số sân đang dùng hoặc đang bảo trì, doanh thu theo tháng, tỉ lệ doanh thu theo loại sân, và top dụng cụ được thuê nhiều nhất. Đây là phần **'MIS'** của hệ thống — chuyển dữ liệu vận hành thành thông tin để ra quyết định."

### 3.3 Đặt sân & tìm sân trống (4:15 – 5:30) ⭐ *chức năng chính*

🖥️ **MÀN HÌNH:** Trang **02. Đặt sân & Lịch trống**. Chọn cụm, loại sân, ngày, giờ → **Tìm sân trống** → chọn sân → **Tạo phiếu đặt**. Sau đó thử đặt **trùng giờ** đó lần nữa để hiện thông báo lỗi.

🎙️ **[THÀNH]:**
> "Đây là nghiệp vụ quan trọng nhất. Nhân viên chọn cụm sân, loại sân, ngày và khung giờ; hệ thống chỉ trả về các sân **còn trống**. Khi tạo phiếu, hệ thống kiểm tra nhiều quy tắc: giờ kết thúc phải sau giờ bắt đầu, **tối thiểu 60 phút**, phải nằm trong **giờ mở cửa** của cụm, và **không được trùng lịch**. Em thử đặt trùng giờ — hệ thống báo *'Sân đã có lịch đặt trùng khung giờ này'*."

📂 **CODE:**
- Backend: [DatSanService.java — createBooking() dòng 81–104](../java/src/main/java/vn/sport/mis/service/DatSanService.java#L81-L104)
- Câu truy vấn kiểm tra trùng: [DatSanRepository.java dòng 16–29](../java/src/main/java/vn/sport/mis/repository/DatSanRepository.java#L16-L29)

🎙️ **[THÀNH]** *(bôi đen dòng `d.gioBatDau < :gioKetThuc AND d.gioKetThuc > :gioBatDau`)*:
> "Điều kiện trùng lịch chỉ gói gọn trong một dòng: hai khoảng thời gian giao nhau khi **giờ bắt đầu cũ nhỏ hơn giờ kết thúc mới** và **giờ kết thúc cũ lớn hơn giờ bắt đầu mới**. Phương thức có `@Transactional` và dùng `findByIdForUpdate` để **khoá dòng sân**, tránh trường hợp hai nhân viên đặt cùng một sân cùng lúc."

### 3.4 Dụng cụ & cho thuê (5:30 – 6:15)

🖥️ **MÀN HÌNH:** Trang **05. Dụng cụ & Cho thuê** — danh sách kho, thuê kèm phiếu đặt, trả dụng cụ (Đã trả / Hư hỏng / Mất).

🎙️ **[THÀNH]:**
> "Mỗi cụm sân có kho dụng cụ riêng. Khi cho thuê, **số lượng khả dụng giảm** theo; khi trả thì cộng lại. Nếu dụng cụ bị hỏng hoặc mất, hệ thống tính **phí bồi thường** vào hóa đơn. Hệ thống cũng chặn thuê dụng cụ **khác cụm sân** hoặc **vượt số lượng còn lại**."

### 3.5 Hóa đơn & thanh toán (6:15 – 6:50)

🖥️ **MÀN HÌNH:** Trang **06. Hóa đơn & Thanh toán** → lập hóa đơn từ phiếu đặt → ghi nhận thanh toán.

🎙️ **[KHANG]:**
> "Từ phiếu đặt sân, hệ thống lập hóa đơn gồm **tiền sân, tiền thuê dụng cụ, phụ thu** và **đối trừ tiền cọc**. Có thể thanh toán nhiều lần; trạng thái hóa đơn tự chuyển sang **Đã thanh toán** khi trả đủ. Các báo cáo công nợ và nợ quá hạn tương ứng với truy vấn Q22, Q23."

### 3.6 Phân quyền theo vai trò (6:50 – 7:30)

🖥️ **MÀN HÌNH:** Đăng xuất → đăng nhập **"Khách (Minh)"** → cho thấy menu ít mục hơn, chỉ thấy phiếu của mình.

🎙️ **[KHANG]:**
> "Hệ thống phân 3 vai trò. **Admin** có toàn quyền. **Quản lý** chỉ thấy dữ liệu **cụm sân mình phụ trách**. **Khách hàng** chỉ thấy và chỉ huỷ được **phiếu của chính mình**. Ở Backend, việc này do lớp `DataScopeGuard` kiểm tra, nên dù gọi API trực tiếp cũng không vượt quyền được."

📂 **CODE:** [DataScopeGuard.java](../java/src/main/java/vn/sport/mis/security/DataScopeGuard.java#L11-L50) · [SecurityConfig.java dòng 35–46](../java/src/main/java/vn/sport/mis/config/SecurityConfig.java#L35-L46)

### 3.7 Lướt bản C# WinForms (7:30 – 8:00)

🖥️ **MÀN HÌNH:** Chuyển sang app C#, đăng nhập Admin, click nhanh qua các trang Dashboard → Đặt sân → Hóa đơn → Báo cáo.

🎙️ **[THÀNH]:**
> "Và đây là bản **C# WinForms**. Các chức năng giống hệt: Dashboard, đặt sân, dụng cụ, hóa đơn, bảo trì, báo cáo. Ở API Mode, nếu em đặt sân bên Java thì bên C# **thấy ngay**, vì hai app dùng chung một database."

---

## PHẦN 4 — SHOW CODE: CÙNG KIẾN TRÚC OOP TRÊN 2 NGÔN NGỮ (8:00 – 11:00)

> 🖥️ Mở **Split Editor**: Java bên trái, C# bên phải.

### 4.1 Interface Repository — tính trừu tượng (Abstraction)

📂 **CODE:**
- Java: [ISportDataRepository.java](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/ISportDataRepository.java#L12-L68)
- C#: [ISportRepository.cs](../csharp/SportCourtMIS.WinForms/Repositories/ISportRepository.cs#L8-L65)

🎙️ **[KHANG]:**
> "Hai bản dùng **cùng một thiết kế hướng đối tượng**. Đầu tiên là một **interface Repository** gom toàn bộ thao tác dữ liệu: đăng nhập, cụm sân, đặt sân, hóa đơn... Giao diện **không cần biết** dữ liệu lấy từ đâu. Khác biệt dễ thấy: bên C# mọi phương thức trả về `Task<...>` — tức là **bất đồng bộ ngay từ thiết kế**."

### 4.2 Hai lớp cài đặt + chọn lúc chạy — tính đa hình (Polymorphism)

📂 **CODE:**
- Java: [SportBusinessService.java dòng 16–29](../java/swing-desktop/src/main/java/vn/sport/desktop/services/SportBusinessService.java#L16-L29)
- C#: [SportAppService.cs dòng 10–26](../csharp/SportCourtMIS.WinForms/Services/SportAppService.cs#L10-L26)

🎙️ **[KHANG]** *(bôi đen dòng chọn repo)*:
> "Interface có hai lớp cài đặt: `ApiSportRepository` gọi REST API và `DemoSportRepository` đọc JSON. Lớp Service chọn một trong hai **lúc chạy** theo chế độ. Java viết bằng phương thức `repo()`, còn C# chỉ cần **một dòng property** dùng `=>`. Đây chính là **đa hình**: cùng lời gọi `repo().createDatSan(...)` nhưng hành vi khác nhau tuỳ đối tượng thật."

### 4.3 Xử lý dữ liệu tập hợp — Stream API vs LINQ

📂 **CODE:**
- Java: [DemoSportRepository.java — findAvailableCourts() dòng 168+](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/DemoSportRepository.java#L168-L185)
- C#: [DemoSportRepository.cs — FindAvailableCourtsAsync() dòng 190–205](../csharp/SportCourtMIS.WinForms/Repositories/DemoSportRepository.cs#L190-L205)

🎙️ **[THÀNH]:**
> "Tìm sân trống ở Demo Mode: Java dùng **Stream API** — `stream().filter(...)`; C# dùng **LINQ** — `.Where(...)`. Ý tưởng giống nhau, nhưng LINQ được tích hợp sâu vào ngôn ngữ C# nên đọc gần như câu truy vấn SQL."

### 4.4 Gọi API + JWT

📂 **CODE:**
- Java: [ApiSportRepository.java dòng 25–40](../java/swing-desktop/src/main/java/vn/sport/desktop/repositories/ApiSportRepository.java#L25-L40) — `java.net.http.HttpClient` + Jackson `ObjectMapper`
- C#: [ApiClient.cs dòng 40–95](../csharp/SportCourtMIS.WinForms/Services/ApiClient.cs#L40-L95) — `HttpClient` + `System.Text.Json`

🎙️ **[THÀNH]:**
> "Cả hai đều tự gắn header `Authorization: Bearer <token>` sau khi đăng nhập. Java cần thư viện **Jackson** để đọc JSON, còn C# có sẵn `System.Text.Json` trong .NET, **không cần thêm thư viện**."

### 4.5 Biểu đồ

📂 **CODE:**
- Java: [SportChartFactory.java dòng 45–95](../java/swing-desktop/src/main/java/vn/sport/desktop/charts/SportChartFactory.java#L45-L95) — dùng thư viện **JFreeChart**
- C#: [ChartCanvasPanel.cs — OnPaint() dòng 75–130](../csharp/SportCourtMIS.WinForms/Charts/ChartCanvasPanel.cs#L75-L130) — **tự vẽ bằng GDI+**

🎙️ **[KHANG]:**
> "Phần biểu đồ cho thấy hai hướng khác nhau. Java tận dụng **hệ sinh thái Maven** — chỉ cần thêm JFreeChart vào `pom.xml`. Bên C#, nhóm em **kế thừa `UserControl` và override `OnPaint`** để tự vẽ bằng GDI+, nên app C# **không phụ thuộc thư viện ngoài nào** — đây cũng là ví dụ về **kế thừa** trong OOP."

---

## PHẦN 5 — SO SÁNH JAVA vs C# — VÌ SAO DÙNG MỖI NGÔN NGỮ (11:00 – 15:00)

### 5.1 Vì sao dùng JAVA? (11:00 – 12:30)

🖥️ **MÀN HÌNH:** Mở [pom.xml (backend)](../java/pom.xml) và [pom.xml (swing)](../java/swing-desktop/pom.xml).

🎙️ **[THÀNH]:**
> "Nhóm em chọn **Java** cho **Backend** và **một bản desktop** vì 4 lý do:
>
> **Một — Chạy đa nền tảng.** Java chạy trên **JVM**, nên file `.jar` này chạy được trên Windows, macOS lẫn Linux mà không cần sửa code — đúng tinh thần *'Write once, run anywhere'*.
>
> **Hai — Spring Boot là chuẩn mực cho Backend doanh nghiệp.** Chỉ với vài annotation như `@RestController`, `@Transactional`, `@Query`, nhóm em có ngay REST API, quản lý giao dịch, bảo mật JWT với **Spring Security**, và ánh xạ 14 bảng bằng **JPA/Hibernate**.
>
> **Ba — Hệ sinh thái thư viện rất lớn** qua Maven: FlatLaf cho giao diện hiện đại, JFreeChart cho biểu đồ, Jackson cho JSON, JUnit 5 để kiểm thử.
>
> **Bốn — Dùng chung một ngôn ngữ cho Backend và Desktop**, nên các model, enum và quy tắc nghiệp vụ được viết nhất quán, dễ đối chiếu."

📂 **CODE (show annotation):** [DatSanController.java dòng 16–56](../java/src/main/java/vn/sport/mis/controller/DatSanController.java#L16-L56)

### 5.2 Vì sao dùng C#? (12:30 – 14:00)

🖥️ **MÀN HÌNH:** Mở [SportCourtMIS.WinForms.csproj](../csharp/SportCourtMIS.WinForms/SportCourtMIS.WinForms.csproj) (chỉ 11 dòng), rồi [DatSanControl.cs dòng 57–58](../csharp/SportCourtMIS.WinForms/Forms/DatSanControl.cs#L57-L58) và [ApiDtos.cs dòng 19–30](../csharp/SportCourtMIS.WinForms/Models/ApiDtos.cs#L19-L30).

🎙️ **[KHANG]:**
> "Còn bản desktop thứ hai nhóm em chọn **C# với .NET 8 WinForms**, vì:
>
> **Một — Tích hợp sâu với Windows.** Đa số máy ở quầy lễ tân sân thể thao dùng Windows. WinForms là thư viện **gốc của Windows**, giao diện hiển thị đúng chuẩn, khởi động nhanh, và có thể **publish thành một file `.exe`** gửi cho khách chạy luôn.
>
> **Hai — `async/await` có sẵn trong ngôn ngữ.** Thầy/cô nhìn dòng này: `btnCreate.Click += async (_, _) => await CreateBookingAsync();` — gọi API mà giao diện **không bị treo**, chỉ một dòng. Bên Java phải tạo một `SwingWorker` với hai phương thức `doInBackground` và `done`.
>
> **Ba — Cú pháp hiện đại, gọn hơn**: `record` để khai báo DTO chỉ trong một dòng, **property**, **LINQ**, **Nullable reference types** giúp trình biên dịch cảnh báo lỗi `null` ngay khi viết code.
>
> **Bốn — Thư viện chuẩn của .NET rất đầy đủ**: HttpClient, JSON, vẽ đồ hoạ GDI+ đều có sẵn — file `.csproj` của nhóm em **không có một package NuGet nào**."

### 5.3 Bảng so sánh tổng hợp (14:00 – 15:00)

🖥️ **MÀN HÌNH:** Hiện bảng dưới (dán lên slide hoặc để nguyên trong file markdown này).

| Tiêu chí | ☕ Java (Swing + Spring Boot) | #️⃣ C# (.NET 8 WinForms) |
|---|---|---|
| Nền tảng chạy | JVM — **đa nền tảng** (Win/macOS/Linux) | .NET — WinForms **chỉ Windows** |
| Vai trò trong đồ án | **Backend REST API** + Desktop | Desktop cho quầy lễ tân Windows |
| Giao diện | Swing + FlatLaf (cần thư viện) | WinForms native, có Designer |
| Xử lý bất đồng bộ | `SwingWorker`, `CompletableFuture` | `async / await` + `Task<T>` |
| Xử lý tập hợp | Stream API (`filter`, `map`) | LINQ (`Where`, `Select`) |
| Khai báo DTO | `record` (Java 16+) | `record`, property, `init` |
| An toàn `null` | `Optional<T>` (thủ công) | Nullable reference types (trình biên dịch kiểm tra) |
| JSON | Jackson (thư viện ngoài) | `System.Text.Json` (có sẵn) |
| Biểu đồ | JFreeChart | Tự vẽ GDI+ (`OnPaint`) |
| Quản lý thư viện | Maven (`pom.xml`) | NuGet (`.csproj`) |
| Đóng gói | `.jar` (cần JRE) | `.exe` (publish self-contained) |

🎙️ **[THÀNH]:**
> "Tóm lại, **Java và C# rất giống nhau về tư tưởng OOP** — cả hai đều có class, interface, kế thừa, đa hình, generic — nên nhóm em giữ được **cùng một kiến trúc** trên cả hai bản. Khác biệt nằm ở **hệ sinh thái**: Java mạnh ở **đa nền tảng và Backend doanh nghiệp**, còn C# mạnh ở **ứng dụng Windows và cú pháp hiện đại, gọn gàng**. Vì vậy nhóm em dùng **Java cho Backend và bản đa nền tảng**, dùng **C# cho bản desktop tối ưu trên Windows**."

---

## PHẦN 6 — CƠ SỞ DỮ LIỆU & 30 TRUY VẤN (15:00 – 16:30) *(tuỳ chọn)*

🖥️ **MÀN HÌNH:** Mở [Queries_Q01_Q30.sql](../database/Queries_Q01_Q30.sql) và [BaoCaoRepository.java dòng 50–90 (Q21 doanh thu 12 tháng)](../java/src/main/java/vn/sport/mis/repository/BaoCaoRepository.java#L50-L90).

🎙️ **[KHANG]:**
> "Phần cơ sở dữ liệu có 30 truy vấn T-SQL: em phụ trách **Q01–Q15** về danh mục, đặt sân, dụng cụ; bạn Thành phụ trách **Q16–Q30** về hóa đơn, doanh thu, công nợ và báo cáo MIS. Các truy vấn báo cáo được gọi trực tiếp từ Backend, ví dụ **Q21 — doanh thu thực thu đủ 12 tháng**, kể cả tháng không có doanh thu vẫn hiện giá trị 0 để vẽ biểu đồ."

---

## PHẦN 7 — KẾT LUẬN (16:30 – 17:30)

🖥️ **MÀN HÌNH:** Hai app Java và C# đặt cạnh nhau trên màn hình.

🎙️ **[THÀNH]:**
> "Tổng kết lại, nhóm em đã hoàn thành:
> - Cơ sở dữ liệu **14 bảng**, hơn **4.000 bản ghi**, **30 truy vấn** nghiệp vụ;
> - **Backend Spring Boot** có JWT và phân quyền 3 vai trò;
> - **Hai ứng dụng desktop** Java Swing và C# WinForms với cùng kiến trúc OOP và cùng chức năng;
> - Cơ chế **tự động chuyển API Mode / Demo Mode** để luôn chạy được.
>
> Hướng phát triển: thêm thanh toán QR, nhắc lịch qua SMS/Zalo, và một ứng dụng di động cho khách tự đặt sân."

🎙️ **[KHANG]:**
> "Cảm ơn thầy/cô và các bạn đã theo dõi!"

---

## 📌 Phụ lục — Câu hỏi thầy/cô có thể hỏi & gợi ý trả lời

| Câu hỏi | Gợi ý trả lời |
|---|---|
| Sao không làm 1 bản cho gọn? | Để so sánh 2 ngôn ngữ trên cùng một bài toán; đồng thời chứng minh Backend REST độc lập với client — client viết bằng gì cũng dùng được. |
| Chống đặt trùng khi 2 người bấm cùng lúc? | `@Transactional` + `findByIdForUpdate` (khoá dòng sân) + truy vấn `existsOverlappingBooking` kiểm tra giao nhau của khoảng thời gian. |
| Mật khẩu lưu thế nào? | Lưu **hash BCrypt** (`PasswordEncoder` trong `SecurityConfig`), không lưu mật khẩu gốc. |
| Demo Mode có ghi được không? | Có — ghi vào bộ nhớ rồi lưu ra file JSON cục bộ (Java: Jackson `writeValue`, C#: `File.WriteAllText`). Bên Java các phương thức ghi có `synchronized` để an toàn luồng. |
| Java có `async/await` không? | Không có từ khoá này; dùng `CompletableFuture`, `SwingWorker`, hoặc Virtual Threads (Java 21). |
| C# chạy trên macOS được không? | Bản thân .NET thì được, nhưng **WinForms chỉ chạy trên Windows**; muốn đa nền tảng phải dùng MAUI/Avalonia. |
