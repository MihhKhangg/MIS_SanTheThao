-- ============================================================
-- 20 CÂU TRUY VẤN T-SQL CỐT LÕI (Q01–Q20) - CỤM SÂN THỂ THAO & DỤNG CỤ
-- Thành viên 1: 25110227 - Đặng Đoàn Minh Khang (Q01–Q10)
-- Thành viên 2: 25110335 - Ngô Đức Thành (Q11–Q20)
-- (Đã rút gọn từ 30 câu, bỏ 10 câu trùng lặp / ít giá trị vận hành)
-- ============================================================

DECLARE @Ngay DATE = '2026-12-29';
DECLARE @Nam SMALLINT = 2026;
DECLARE @MaCum INT = 1;
DECLARE @GioBatDau TIME(0) = '18:00:00';
DECLARE @GioKetThuc TIME(0) = '20:00:00';
DECLARE @TuKhoa NVARCHAR(100) = N'Minh';
DECLARE @TuNgay DATE = '2026-12-01';
DECLARE @DenNgay DATE = '2027-01-01';

-- ============================================================
-- NHÓM 1: Q01–Q10 (Đặng Đoàn Minh Khang — 25110227)
-- Quản trị tài khoản, danh mục sân/giá & nghiệp vụ đặt sân
-- ============================================================

-- Q01: Danh sách tài khoản và vai trò hệ thống
SELECT n.MaNguoiDung, n.TenDangNhap, n.HoTen, n.Email, n.SoDienThoai, v.TenVaiTro, n.TrangThai
FROM NguoiDung n
INNER JOIN VaiTro v ON v.MaVaiTro = n.MaVaiTro
ORDER BY n.MaNguoiDung;

-- Q02: Tìm kiếm khách hàng theo họ tên hoặc số điện thoại
SELECT MaKhachHang, HoTen, SoDienThoai, HangThanhVien, GioiTinh, TrangThai
FROM KhachHang
WHERE HoTen LIKE N'%' + @TuKhoa + N'%' OR SoDienThoai LIKE '%' + @TuKhoa + '%'
ORDER BY HoTen;

-- Q03: Bảng giá khung giờ đang áp dụng theo cụm sân
SELECT k.MaKhungGio, c.TenCum, k.LoaiSan, k.LoaiNgay, k.TenKhungGio, k.GioBatDau, k.GioKetThuc, k.DonGiaGio
FROM KhungGioGia k
INNER JOIN CumSan c ON c.MaCum = k.MaCum
WHERE k.TrangThai = 1 AND k.MaCum = @MaCum
ORDER BY k.LoaiSan, k.LoaiNgay, k.GioBatDau;

-- Q04: Tổng hợp tình trạng sân theo cụm (Dashboard)
SELECT c.MaCum, c.TenCum, COUNT(s.MaSan) AS TongSan,
       SUM(CASE WHEN s.TrangThai = 'SanSang' THEN 1 ELSE 0 END) AS SanSanSang,
       SUM(CASE WHEN s.TrangThai = 'BaoTri' THEN 1 ELSE 0 END) AS SanBaoTri,
       SUM(CASE WHEN s.LoaiSan = 'CauLong' THEN 1 ELSE 0 END) AS SoSanCauLong,
       SUM(CASE WHEN s.LoaiSan = 'Pickleball' THEN 1 ELSE 0 END) AS SoSanPickleball
FROM CumSan c
LEFT JOIN SanTheThao s ON s.MaCum = c.MaCum
GROUP BY c.MaCum, c.TenCum
ORDER BY c.MaCum;

-- Q05: Danh sách cụm sân kèm thông tin người quản lý
SELECT c.MaCum, c.TenCum, c.DiaChi, c.SoDienThoai AS DienThoaiCum, c.GioMoCua, c.GioDongCua,
       n.HoTen AS TenQuanLy, n.SoDienThoai AS DienThoaiQuanLy, c.TrangThai
FROM CumSan c
INNER JOIN NguoiDung n ON n.MaNguoiDung = c.MaQuanLy
ORDER BY c.TenCum;

-- Q06: Tìm sân còn trống theo ngày và khung giờ (Chống trùng lịch)
SELECT s.MaSan, s.MaSoSan, c.TenCum, s.LoaiSan, s.GiaCoBan
FROM SanTheThao s
INNER JOIN CumSan c ON c.MaCum = s.MaCum
WHERE s.TrangThai = 'SanSang' AND c.TrangThai = 1
  AND c.GioMoCua <= @GioBatDau AND c.GioDongCua >= @GioKetThuc
  AND NOT EXISTS (
      SELECT 1 FROM DatSan d
      WHERE d.MaSan = s.MaSan AND d.NgayDat = @Ngay
        AND d.TrangThai <> 'Huy'
        AND d.GioBatDau < @GioKetThuc AND d.GioKetThuc > @GioBatDau
  )
ORDER BY c.TenCum, s.MaSoSan;

-- Q07: Lịch đặt sân trong ngày
SELECT d.MaPhieuDat, c.TenCum, s.MaSoSan, s.LoaiSan, kh.HoTen AS TenKhachHang, kh.SoDienThoai,
       d.GioBatDau, d.GioKetThuc, d.TienSan, d.TienCoc, d.TrangThai
FROM DatSan d
INNER JOIN SanTheThao s ON s.MaSan = d.MaSan
INNER JOIN CumSan c ON c.MaCum = s.MaCum
INNER JOIN KhachHang kh ON kh.MaKhachHang = d.MaKhachHang
WHERE d.NgayDat = @Ngay AND d.TrangThai <> 'Huy'
ORDER BY c.TenCum, d.GioBatDau, s.MaSoSan;

-- Q08: Thống kê lượt đặt sân và tiền cọc theo 12 tháng
SELECT MONTH(NgayDat) AS Thang, COUNT(*) AS SoLuotDat,
       SUM(TienSan) AS TongTienSanDuKien, SUM(TienCoc) AS TongTienCocCamKet
FROM DatSan
WHERE TrangThai <> 'Huy'
  AND NgayDat >= DATEFROMPARTS(@Nam, 1, 1) AND NgayDat < DATEFROMPARTS(@Nam + 1, 1, 1)
GROUP BY MONTH(NgayDat)
ORDER BY Thang;

-- Q09: Tra cứu lịch sử đặt sân theo khách hàng
SELECT d.MaPhieuDat, kh.HoTen, kh.SoDienThoai, s.MaSoSan, d.NgayDat, d.GioBatDau, d.GioKetThuc, d.TrangThai
FROM DatSan d
INNER JOIN KhachHang kh ON kh.MaKhachHang = d.MaKhachHang
INNER JOIN SanTheThao s ON s.MaSan = d.MaSan
WHERE kh.HoTen LIKE N'%' + @TuKhoa + N'%' OR kh.SoDienThoai LIKE '%' + @TuKhoa + '%'
ORDER BY d.NgayDat DESC, d.GioBatDau DESC;

-- Q10: Top 5 sân có tần suất đặt cao nhất trong năm
SELECT TOP (5) s.MaSan, s.MaSoSan, c.TenCum, s.LoaiSan, COUNT(d.MaDatSan) AS SoLuotDat
FROM SanTheThao s
INNER JOIN CumSan c ON c.MaCum = s.MaCum
INNER JOIN DatSan d ON d.MaSan = s.MaSan
WHERE d.TrangThai <> 'Huy'
  AND d.NgayDat >= DATEFROMPARTS(@Nam, 1, 1) AND d.NgayDat < DATEFROMPARTS(@Nam + 1, 1, 1)
GROUP BY s.MaSan, s.MaSoSan, c.TenCum, s.LoaiSan
ORDER BY SoLuotDat DESC, s.MaSan;

-- ============================================================
-- NHÓM 2: Q11–Q20 (Ngô Đức Thành — 25110335)
-- Dụng cụ cho thuê, tài chính/công nợ, bảo trì & báo cáo MIS
-- ============================================================

-- Q11: Thống kê dụng cụ được thuê nhiều nhất và tồn kho
SELECT dc.MaDungCu, c.TenCum, dc.TenDungCu, dc.LoaiDungCu, dc.SoLuongTong, dc.SoLuongKhaDung,
       COALESCE(SUM(t.SoLuong), 0) AS TongSoLuongDaThue
FROM DungCu dc
INNER JOIN CumSan c ON c.MaCum = dc.MaCum
LEFT JOIN ThueDungCu t ON t.MaDungCu = dc.MaDungCu AND t.TrangThai <> 'Huy'
GROUP BY dc.MaDungCu, c.TenCum, dc.TenDungCu, dc.LoaiDungCu, dc.SoLuongTong, dc.SoLuongKhaDung
ORDER BY TongSoLuongDaThue DESC, dc.MaDungCu;

-- Q12: Danh sách dụng cụ đang được khách thuê chưa trả
SELECT t.MaThue, d.MaPhieuDat, kh.HoTen AS TenKhachHang, kh.SoDienThoai, dc.TenDungCu, t.SoLuong, t.ThoiGianGiao
FROM ThueDungCu t
INNER JOIN DatSan d ON d.MaDatSan = t.MaDatSan
INNER JOIN KhachHang kh ON kh.MaKhachHang = d.MaKhachHang
INNER JOIN DungCu dc ON dc.MaDungCu = t.MaDungCu
WHERE t.TrangThai = 'DangThue'
ORDER BY t.ThoiGianGiao ASC, t.MaThue;

-- Q13: Thống kê dụng cụ hư hỏng và tiền bồi thường dự kiến
SELECT t.MaThue, d.MaPhieuDat, kh.HoTen AS TenKhachHang, dc.TenDungCu, t.SoLuong, dc.GiaBoiThuong,
       (t.SoLuong * dc.GiaBoiThuong) AS TienBoiThuongDuKien, t.ThoiGianTra
FROM ThueDungCu t
INNER JOIN DatSan d ON d.MaDatSan = t.MaDatSan
INNER JOIN KhachHang kh ON kh.MaKhachHang = d.MaKhachHang
INNER JOIN DungCu dc ON dc.MaDungCu = t.MaDungCu
WHERE t.TrangThai = 'HuHong'
ORDER BY t.ThoiGianTra DESC, t.MaThue;

-- Q14: Doanh thu thực thu đủ 12 tháng (CTE)
;WITH ThangTrongNam AS (SELECT v.Thang FROM (VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12)) v(Thang)),
ThuTheoThang AS (
    SELECT MONTH(t.NgayThanhToan) AS Thang, SUM(t.SoTien) AS DoanhThu
    FROM ThanhToan t
    INNER JOIN HoaDon h ON h.MaHoaDon = t.MaHoaDon
    WHERE h.TrangThai = 'DaPhatHanh'
      AND t.NgayThanhToan >= DATEFROMPARTS(@Nam, 1, 1) AND t.NgayThanhToan < DATEFROMPARTS(@Nam + 1, 1, 1)
    GROUP BY MONTH(t.NgayThanhToan)
)
SELECT @Nam AS Nam, m.Thang, COALESCE(a.DoanhThu, 0) AS DoanhThuThucThu
FROM ThangTrongNam m
LEFT JOIN ThuTheoThang a ON a.Thang = m.Thang
ORDER BY m.Thang;

-- Q15: Danh sách hóa đơn còn công nợ
SELECT h.MaHoaDon, d.MaPhieuDat, h.NgayLap, h.HanThanhToan, h.TongTien,
       COALESCE(SUM(t.SoTien), 0) AS DaThu, h.TongTien - COALESCE(SUM(t.SoTien), 0) AS ConNo
FROM HoaDon h
INNER JOIN DatSan d ON d.MaDatSan = h.MaDatSan
LEFT JOIN ThanhToan t ON t.MaHoaDon = h.MaHoaDon
WHERE h.TrangThai = 'DaPhatHanh'
GROUP BY h.MaHoaDon, d.MaPhieuDat, h.NgayLap, h.HanThanhToan, h.TongTien
HAVING h.TongTien > COALESCE(SUM(t.SoTien), 0)
ORDER BY h.HanThanhToan ASC, h.MaHoaDon;

-- Q16: Hóa đơn quá hạn thanh toán tính đến ngày hiện tại
SELECT h.MaHoaDon, d.MaPhieuDat, kh.HoTen AS TenKhachHang, kh.SoDienThoai, h.HanThanhToan,
       DATEDIFF(DAY, h.HanThanhToan, @Ngay) AS SoNgayQuaHan,
       h.TongTien - COALESCE(SUM(t.SoTien), 0) AS ConNo
FROM HoaDon h
INNER JOIN DatSan d ON d.MaDatSan = h.MaDatSan
INNER JOIN KhachHang kh ON kh.MaKhachHang = d.MaKhachHang
LEFT JOIN ThanhToan t ON t.MaHoaDon = h.MaHoaDon
WHERE h.TrangThai = 'DaPhatHanh' AND h.HanThanhToan < @Ngay
GROUP BY h.MaHoaDon, d.MaPhieuDat, kh.HoTen, kh.SoDienThoai, h.HanThanhToan, h.TongTien
HAVING h.TongTien > COALESCE(SUM(t.SoTien), 0)
ORDER BY h.HanThanhToan ASC, h.MaHoaDon;

-- Q17: Cơ cấu doanh thu theo loại khoản thu trong năm
SELECT c.LoaiKhoan, COUNT(*) AS SoDongChiTiet, SUM(c.ThanhTien) AS TongGiaTri
FROM ChiTietHoaDon c
INNER JOIN HoaDon h ON h.MaHoaDon = c.MaHoaDon
WHERE h.TrangThai = 'DaPhatHanh'
  AND h.NgayLap >= DATEFROMPARTS(@Nam, 1, 1) AND h.NgayLap < DATEFROMPARTS(@Nam + 1, 1, 1)
GROUP BY c.LoaiKhoan
ORDER BY TongGiaTri DESC;

-- Q18: Danh sách phiếu bảo trì chưa hoàn tất ưu tiên theo mức độ
SELECT b.MaBaoTri, cs.TenCum,
       CASE WHEN b.MaSan IS NOT NULL THEN N'Sân' ELSE N'Dụng cụ' END AS PhanLoai,
       COALESCE(s.MaSoSan, dc.TenDungCu) AS DoiTuongBaoTri, b.TieuDe, b.NgayBao, b.MucUuTien,
       CASE b.MucUuTien WHEN 3 THEN N'Cao' WHEN 2 THEN N'Vừa' ELSE N'Thấp' END AS TenMucUuTien, b.TrangThai
FROM BaoTriSan b
LEFT JOIN SanTheThao s ON s.MaSan = b.MaSan
LEFT JOIN DungCu dc ON dc.MaDungCu = b.MaDungCu
LEFT JOIN CumSan cs ON cs.MaCum = COALESCE(s.MaCum, dc.MaCum)
WHERE b.TrangThai IN ('Moi', 'DangXuLy')
ORDER BY b.MucUuTien DESC, b.NgayBao ASC, b.MaBaoTri;

-- Q19: Thống kê chi phí bảo trì hoàn tất theo tháng
SELECT MONTH(NgayHoanTat) AS Thang, COUNT(*) AS SoPhieuHoanTat, SUM(ChiPhi) AS TongChiPhiBaoTri
FROM BaoTriSan
WHERE TrangThai = 'HoanTat'
  AND NgayHoanTat >= DATEFROMPARTS(@Nam, 1, 1) AND NgayHoanTat < DATEFROMPARTS(@Nam + 1, 1, 1)
GROUP BY MONTH(NgayHoanTat)
ORDER BY Thang;

-- Q20: Báo cáo tổng hợp điều hành kỳ (Doanh thu – Công nợ – Bảo trì)
;WITH ThuTrongKy AS (
    SELECT COALESCE(SUM(t.SoTien), 0) AS DoanhThu
    FROM ThanhToan t
    INNER JOIN HoaDon h ON h.MaHoaDon = t.MaHoaDon
    WHERE h.TrangThai = 'DaPhatHanh' AND t.NgayThanhToan >= @TuNgay AND t.NgayThanhToan < @DenNgay
),
ThuLuyKe AS (
    SELECT MaHoaDon, SUM(SoTien) AS DaThu FROM ThanhToan WHERE NgayThanhToan < @DenNgay GROUP BY MaHoaDon
),
NoCuoiKy AS (
    SELECT COALESCE(SUM(h.TongTien - COALESCE(u.DaThu, 0)), 0) AS CongNo
    FROM HoaDon h
    LEFT JOIN ThuLuyKe u ON u.MaHoaDon = h.MaHoaDon
    WHERE h.TrangThai = 'DaPhatHanh' AND h.NgayLap < @DenNgay
),
BaoTriTrongKy AS (
    SELECT COUNT(*) AS SoPhieuBaoTri FROM BaoTriSan WHERE NgayBao >= @TuNgay AND NgayBao < @DenNgay
)
SELECT YEAR(@TuNgay) AS Nam, MONTH(@TuNgay) AS Thang,
       a.DoanhThu AS DoanhThuThucThu, b.CongNo AS CongNoCuoiKy, c.SoPhieuBaoTri AS SoPhieuBaoTriPhatSinh
FROM ThuTrongKy a CROSS JOIN NoCuoiKy b CROSS JOIN BaoTriTrongKy c;
