# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · Cá nhân dpduc313

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** ứng dụng đặt chuyến (bảng `chuyen_di`, gồm cả luồng của đối tác HK02, TT03, KS01) và hệ thống thanh toán (bảng `thanh_toan`)
**Bên sử dụng:** Data Engineering (pipeline từ bước 1 đến bước 3, chạy 06:00 hằng ngày), báo cáo doanh thu theo kênh của Giám đốc Kinh doanh, nhóm Khoa học dữ liệu (đặc trưng tài xế, bước 4, 07:00 thứ Hai)
**Owner hợp đồng (chức danh):** Trưởng khối Tài chính

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | số nguyên | đồng (VND), không ghi theo nghìn | ≥ 0; bắt buộc với chuyến `hoan_thanh`; 0 chỉ khi có mã khuyến mãi miễn phí; dưới 5.000 cần owner xác nhận | DQ-R01, DQ-R02, DQ-R10, DQ-R11 | completeness, accuracy, timeliness, uniqueness |
| chuyen_di.trang_thai | chuỗi | mã viết thường, nối bằng dấu gạch dưới | {hoan_thanh, huy}; `huy` thì `ket_thuc_luc` trống, `hoan_thanh` thì có `ket_thuc_luc` | DQ-R03, DQ-R04 | conformity, consistency |
| chuyen_di.tai_xe_id | chuỗi | `TX` + 4 chữ số, không hậu tố | mã có trong danh mục tài xế; bắt buộc với chuyến `hoan_thanh` | DQ-R05, DQ-R06 | conformity, completeness |
| chuyen_di.kenh | chuỗi | mã viết thường, nối bằng dấu gạch dưới | {ung_dung, doi_tac, doanh_nghiep} | DQ-R07 | conformity |
| thanh_toan.so_tien | số nguyên | đồng (VND) | ≥ 0; bằng `chuyen_di.gia_cuoc_vnd` của chuyến tương ứng; mỗi chuyến `hoan_thanh` có giá > 0 có ít nhất một thanh toán `thanh_cong` | DQ-R09, DQ-R12 | consistency, completeness |
| thanh_toan.don_vi | chuỗi | mã tiền tệ | chỉ `VND` | DQ-R08 | conformity |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Trưởng khối Tài chính, owner hợp đồng. Với quy tắc đã ghi hành động `chặn` (DQ-R01, DQ-R03, DQ-R08), pipeline tự dừng trước bước 3 mà không cần chờ quyết định; Trưởng khối Tài chính quyết định khi nào cho chạy lại, sau khi bên cung cấp sửa ở nguồn. Trưởng Data Engineering là custodian, thực hiện việc dừng và chạy lại, không quyết định.
**dbt contract có bắt được đổi đơn vị không:** không. dbt model contract chỉ kiểm tên cột và kiểu dữ liệu lúc build. Khi HK02 ghi `so_tien` theo nghìn đồng, cột vẫn là số nguyên nên contract vẫn qua. Chỉ phần đơn vị và miền giá trị của hợp đồng này bắt được: cột `don_vi` phải là `VND` (DQ-R08), và `so_tien` phải bằng giá cước của chuyến (DQ-R09). Cả hai là kiểm tra trên giá trị, chạy mỗi ngày, không phải kiểm tra schema.
