# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · Cá nhân dpduc313

> Mốc: trước buổi Ngày 5. Đọc bốn file `du-lieu/sql/01…04_*.sql` và chạy `python3 scripts/chay_pipeline.py` để xem các bảng phía sau.
> Mỗi dòng là **một cạnh**: cột đích lấy giá trị (hoặc bị ảnh hưởng) từ một cột nguồn. Viết cột dạng `bang.cot`, đúng tên trong pipeline.
> Loại và kiểu con theo OpenLineage (column lineage facet):
>
> - `DIRECT`: giá trị cột đích tính từ cột nguồn. Kiểu con `IDENTITY` (chép nguyên), `TRANSFORMATION` (biến đổi từng dòng), `AGGREGATION` (gộp nhiều dòng: SUM, AVG, COUNT, MAX).
> - `INDIRECT`: cột nguồn không vào giá trị nhưng quyết định dòng nào có mặt hoặc nhóm thế nào. Kiểu con `FILTER` (WHERE), `JOIN` (ON), `GROUP_BY`, `SORT`, `WINDOW`, `CONDITIONAL` (CASE WHEN).
>
> Cạnh INDIRECT là cạnh hay bị bỏ sót nhất, và cũng là cạnh làm hỏng báo cáo khi nguồn đổi giá trị. Cần ít nhất 12 cạnh,
> có cạnh tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`, có ít nhất một cạnh `FILTER`, `JOIN` và `CONDITIONAL`.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.chuyen_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.chuyen_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| stg_thanh_toan.don_vi | thanh_toan.don_vi | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.chuyen_id | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |

Ghi chú về ba cạnh dễ bỏ sót:

- Cạnh JOIN từ `stg_thanh_toan.chuyen_id` tới `doanh_thu_theo_kenh.so_chuyen`. `so_chuyen` là `COUNT(*)` sau `LEFT JOIN`. Vì vậy một chuyến có hai thanh toán thành công sẽ bị đếm hai lần dù bảng chuyến đi không đổi.
- Cạnh FILTER từ `chuyen_di.trang_thai` tới `stg_chuyen_di.gia_cuoc_vnd`. Tuần 48 có 3 chuyến ghi `hoan thanh`, có dấu cách thay cho gạch dưới. Bước 1 bỏ chúng mà không báo gì, nên chúng mất khỏi doanh thu và số chuyến (DQ-R03).
- Cạnh CONDITIONAL từ `chuyen_di.trang_thai` tới `dac_trung_tai_xe.gia_tb_vnd`. Bước 4 đọc bảng gốc, nên chuyến `hoan thanh` không vào giá trung bình nhưng vẫn vào mẫu số của `ty_le_huy`.

## Phân tích tác động

> Thay đổi có thật ở tuần 48 (sự cố DQ-1).

**Thay đổi:** hệ thống thanh toán của đối tác HK02 bắt đầu ghi `thanh_toan.so_tien` theo nghìn đồng, kèm `thanh_toan.don_vi = 'nghin_VND'`. Kiểu cột vẫn là số nguyên nên không có gì báo lỗi lúc nạp.
**Cột hạ nguồn bị ảnh hưởng:** `stg_thanh_toan.so_tien` (chép nguyên), rồi `doanh_thu_theo_kenh.doanh_thu_vnd` của kênh `doi_tac` (SUM cộng lẫn hai đơn vị). Bước 2 có chép `don_vi` sang `stg_thanh_toan.don_vi`, nhưng bước 3 không đọc cột này, nên không cột hạ nguồn nào còn mang thông tin đơn vị. `dac_trung_tai_xe` không đọc `thanh_toan`, nên không bị ảnh hưởng.
**Báo cho:** Trưởng khối Tài chính (owner `thanh_toan.so_tien`, `thanh_toan.don_vi`), Steward dữ liệu doanh thu, và Giám đốc Kinh doanh vì dashboard của Giám đốc đọc `doanh_thu_theo_kenh`.
**Chặn, cảnh báo hay cách ly:** chặn. DQ-R08 chạy lúc 06:00, trước bước 3; còn thanh toán nào khác `VND` thì không chạy bước 3.
**Vì sao:** doanh thu là số dùng để ra quyết định tiền bạc. Tuần 48, doanh thu kênh `doi_tac` lên dashboard là 6.436.512 đồng, trong đó 15 thanh toán của HK02 bị cộng như thể nhỏ hơn 1.000 lần. Cách ly từng dòng thì doanh thu kênh `doi_tac` vẫn sai, vì hụt mất 15 thanh toán; dashboard trễ một buổi còn hơn đưa một con số sai cho Giám đốc.

## Chất lượng cho mô hình

> Bước 4 do nhóm Khoa học dữ liệu chạy mỗi thứ Hai để chấm điểm tài xế (xếp chuyến ưu tiên, thưởng tuần).

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** `gia_tb_vnd` bị kéo **xuống** ở các tài xế có giá ghi theo nghìn đồng hoặc giá âm: TX0046 (105), TX0017 (26), TX0040 (90), TX0035 (107), TX0010 (−103.000), TX0020 (−145.000). Ba tài xế TX0010, TX0017, TX0046 nằm trong năm tài xế có giá trung bình thấp nhất của `scripts/chay_pipeline.py`, nên bị xếp hạng thấp oan. `so_chuyen_dat` bị **tách** ở tài xế có mã đăng ký hai lần (TX0041 và TX0041-B, TX0023 và TX0023-B), và bị **cộng thừa** ở 3 chuyến lặp. `chuyen_cuoi_luc` của TX0002 và TX0035 là 2026-12-29, tức **ở tương lai**, nên hai tài xế này trông như vừa chạy. `ty_le_huy` bị kéo **xuống** nhẹ ở tài xế có chuyến `hoan thanh`, vì chuyến đó vào mẫu số mà không vào tử số.
**Lệch giữa lúc huấn luyện và lúc chạy:** bước 4 đọc thẳng `chuyen_di` gốc mỗi thứ Hai, không qua lọc của bước 1. Nếu mô hình được huấn luyện trên dữ liệu lịch sử đã làm sạch (đơn vị đúng, trạng thái chuẩn, mỗi tài xế một mã) thì lúc chạy nó nhận phân phối khác: `gia_tb_vnd` có đuôi gần 0 và âm, xuất hiện mã tài xế mới như TX0023-B mà mô hình chưa thấy. Mô hình không báo lỗi, chỉ chấm sai. Repo chưa có thông tin về dữ liệu huấn luyện, nên đây là giả định cần hỏi nhóm Khoa học dữ liệu.
**Quy tắc nào của nhóm nên chạy trước bước 4:** DQ-R02 (giá dưới 5.000), DQ-R03 (trạng thái ngoài miền), DQ-R05 và DQ-R06 (mã tài xế), DQ-R11 (chuyến lặp). Chưa có quy tắc nào bắt `ket_thuc_luc` ở tương lai; nên thêm một quy tắc chiều Hợp lệ cho cột này trước khi bước 4 dùng `chuyen_cuoi_luc`.
