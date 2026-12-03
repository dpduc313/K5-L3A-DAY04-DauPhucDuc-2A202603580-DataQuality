-- Quy tắc chất lượng chạy được · CaseCo · Nhóm …
-- Mốc: trước buổi Ngày 5. Chạy thử: python3 -m labkit --chay-luat
--
-- Quy ước (handout 10):
--   * Mỗi quy tắc mở đầu bằng MỘT dòng tiêu đề:  -- DQ-R01 | Chiều | bang.cot
--     Chiều là một trong: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ (và "Hợp lý" nếu cần).
--     Mã và chiều phải trùng thẻ trong quy-tac-cde.md.
--   * Sau tiêu đề là đúng MỘT câu SELECT (hoặc WITH ... SELECT) trả về MỘT số: số dòng vi phạm.
--   * Bảng có sẵn: chuyen_di, thanh_toan (tên cột như file CSV, ô trống là NULL).
--     gia_cuoc_vnd và so_tien là số nguyên; thời điểm là chữ 'YYYY-MM-DD HH:MM'.
--   * :ngay_trich là thời điểm trích dữ liệu ('2026-11-30 06:00'), dùng cho chiều Kịp thời.
--   * Chỉ đọc. Câu INSERT, UPDATE, DELETE, CREATE bị chặn.
--   * Quy tắc phải bắt LOẠI lỗi, không bắt từng mã chuyến. Coach chấm trên một tuần dữ liệu khác mà
--     nhóm không được xem: "WHERE chuyen_id = 'CX48038'" sẽ không bắt được gì ở tuần đó.
--
-- Ví dụ (đã tắt, không được chấm; chữ "VD" đứng trước nên labkit bỏ qua):
-- VD DQ-R00 | Đầy đủ | thanh_toan.chuyen_id
-- SELECT COUNT(*) FROM thanh_toan WHERE chuyen_id IS NULL OR TRIM(chuyen_id) = '';
--
-- Viết quy tắc của nhóm từ dưới dòng này.

-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND gia_cuoc_vnd IS NULL;

-- DQ-R02 | Chính xác | chuyen_di.gia_cuoc_vnd
-- Giá 0 không tính: có thể là chuyến miễn phí hợp lệ (mã FREE100).
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND gia_cuoc_vnd > 0 AND gia_cuoc_vnd < 5000;

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai IS NULL OR trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
SELECT COUNT(*) FROM chuyen_di
WHERE (trang_thai = 'hoan_thanh' AND ket_thuc_luc IS NULL)
   OR (trang_thai = 'huy' AND ket_thuc_luc IS NOT NULL);

-- DQ-R05 | Hợp lệ | chuyen_di.tai_xe_id
SELECT COUNT(*) FROM chuyen_di
WHERE tai_xe_id IS NOT NULL
  AND (length(tai_xe_id) <> 6 OR tai_xe_id NOT GLOB 'TX[0-9][0-9][0-9][0-9]');

-- DQ-R06 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND (tai_xe_id IS NULL OR TRIM(tai_xe_id) = '');

-- DQ-R07 | Hợp lệ | chuyen_di.kenh
SELECT COUNT(*) FROM chuyen_di
WHERE kenh IS NULL OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R08 | Hợp lệ | thanh_toan.don_vi
SELECT COUNT(*) FROM thanh_toan
WHERE don_vi IS NULL OR don_vi <> 'VND';

-- DQ-R09 | Nhất quán | thanh_toan.so_tien
SELECT COUNT(*) FROM thanh_toan AS t
JOIN chuyen_di AS c ON c.chuyen_id = t.chuyen_id
WHERE t.trang_thai = 'thanh_cong' AND t.don_vi = 'VND'
  AND c.gia_cuoc_vnd IS NOT NULL AND t.so_tien <> c.gia_cuoc_vnd;

-- DQ-R10 | Kịp thời | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND ket_thuc_luc IS NOT NULL AND ghi_nhan_luc IS NOT NULL
  AND ket_thuc_luc <= :ngay_trich
  AND (julianday(ghi_nhan_luc) - julianday(ket_thuc_luc)) * 24 * 60 > 120;

-- DQ-R11 | Duy nhất | chuyen_di.gia_cuoc_vnd
-- Đếm số dòng thừa: một chuyen_id xuất hiện n lần thì có n - 1 dòng thừa.
SELECT COALESCE(SUM(so_lan - 1), 0) FROM (
  SELECT chuyen_id, COUNT(*) AS so_lan FROM chuyen_di
  GROUP BY chuyen_id HAVING COUNT(*) > 1
);

-- DQ-R12 | Đầy đủ | thanh_toan.so_tien
SELECT COUNT(*) FROM chuyen_di AS c
WHERE c.trang_thai = 'hoan_thanh'
  AND NOT (c.gia_cuoc_vnd = 0 AND c.ma_khuyen_mai IS NOT NULL)
  AND NOT EXISTS (
    SELECT 1 FROM thanh_toan AS t
    WHERE t.chuyen_id = c.chuyen_id AND t.trang_thai = 'thanh_cong'
  );
