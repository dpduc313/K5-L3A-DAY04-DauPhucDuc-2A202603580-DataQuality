# Quy tắc chất lượng cho CDE · Cá nhân dpduc313

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

### DQ-R01 · Giá cước trống ở chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến có `trang_thai = 'hoan_thanh'`, theo ngày |
| Ngưỡng | 0 chuyến vi phạm mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính |
| Phục vụ quyết định | Tài chính chốt doanh thu theo kênh hằng ngày |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp vì Gemini hết quota; dpduc313 duyệt ngưỡng, mức và hành động · **Hành động khi trượt:** chặn

### DQ-R02 · Giá cước nghi ghi theo nghìn đồng

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `hoan_thanh` có 0 < `gia_cuoc_vnd` < 5.000; giá 0 không tính vì có thể là chuyến miễn phí hợp lệ |
| Ngưỡng | 0 chuyến vi phạm mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi |
| Phục vụ quyết định | Doanh thu và giá cước trung bình theo kênh |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp vì Gemini hết quota; dpduc313 duyệt ngưỡng, mức và hành động · **Hành động khi trượt:** cách ly

### DQ-R03 · Trạng thái chuyến ngoài miền giá trị

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi chuyến, theo ngày đặt |
| Ngưỡng | 0 chuyến có `trang_thai` ngoài {hoan_thanh, huy} mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính |
| Phục vụ quyết định | Số chuyến và doanh thu: bước lọc `hoan_thanh` làm mất âm thầm chuyến có trạng thái sai |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp vì Gemini hết quota; dpduc313 duyệt ngưỡng, mức và hành động · **Hành động khi trượt:** chặn

### DQ-R04 · Trạng thái mâu thuẫn với thời điểm kết thúc

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · chuyến `hoan_thanh` thiếu `ket_thuc_luc`, hoặc chuyến `huy` có `ket_thuc_luc` |
| Ngưỡng | 0 chuyến vi phạm mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Steward dữ liệu chuyến đi |
| Phục vụ quyết định | Báo cáo tỷ lệ hủy chuyến của Vận hành |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp vì Gemini hết quota; dpduc313 duyệt ngưỡng, mức và hành động · **Hành động khi trượt:** cảnh báo

### DQ-R05 · Mã tài xế sai định dạng

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · chuyến có `tai_xe_id` khác dạng TX + 4 chữ số |
| Ngưỡng | 0 chuyến vi phạm mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R05 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng nhóm Quản lý tài xế |
| Phục vụ quyết định | Đặc trưng chấm điểm tài xế, xếp chuyến ưu tiên và thưởng tuần |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp vì Gemini hết quota; dpduc313 duyệt ngưỡng, mức và hành động · **Hành động khi trượt:** cách ly

### DQ-R06 · Chuyến hoàn thành thiếu mã tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · chuyến `hoan_thanh` có `tai_xe_id` trống |
| Ngưỡng | 0 chuyến vi phạm mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng nhóm Quản lý tài xế |
| Phục vụ quyết định | Đặc trưng chấm điểm tài xế, xếp chuyến ưu tiên và thưởng tuần |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp vì Gemini hết quota; dpduc313 duyệt ngưỡng, mức và hành động · **Hành động khi trượt:** cách ly

### DQ-R07 · Kênh ngoài miền giá trị

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi chuyến, theo ngày đặt |
| Ngưỡng | 0 chuyến có `kenh` ngoài {ung_dung, doi_tac, doanh_nghiep} mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R07 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi |
| Phục vụ quyết định | Doanh thu theo kênh trên dashboard của Giám đốc Kinh doanh: giá trị như `app` hay `Doi tac` tạo ra một kênh lạ và làm hụt doanh thu kênh thật |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp theo khuôn DQ-R01 đến DQ-R06 khi dpduc313 nhờ điền phần trước Ngày 5; ngưỡng, mức và hành động chờ dpduc313 duyệt · **Hành động khi trượt:** cách ly

### DQ-R08 · Thanh toán không ghi theo VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · mọi thanh toán, theo ngày thanh toán |
| Ngưỡng | 0 thanh toán có `don_vi` khác `VND` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R08 · chạy lúc 06:00 hằng ngày, trước bước 3 của pipeline |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính |
| Phục vụ quyết định | Doanh thu báo cáo: bước 3 cộng thẳng `so_tien`, nên một thanh toán ghi theo nghìn đồng làm doanh thu kênh hụt gần 1.000 lần (sự cố DQ-1) |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp từ quy tắc mới đề xuất trong sự cố DQ-1 khi dpduc313 nhờ điền phần trước Ngày 5; ngưỡng, mức và hành động chờ dpduc313 duyệt · **Hành động khi trượt:** chặn

### DQ-R09 · Số tiền thanh toán lệch giá cước

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.so_tien` · thanh toán `thanh_cong` ghi `VND`, đối chiếu với `chuyen_di.gia_cuoc_vnd` của chuyến tương ứng |
| Ngưỡng | 0 thanh toán có `so_tien` khác `gia_cuoc_vnd` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R09 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu doanh thu |
| Phục vụ quyết định | Đối soát doanh thu giữa ứng dụng và hệ thống thanh toán |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp theo khuôn DQ-R01 đến DQ-R06 khi dpduc313 nhờ điền phần trước Ngày 5; ngưỡng, mức và hành động chờ dpduc313 duyệt · **Hành động khi trượt:** cách ly

### DQ-R10 · Chuyến hoàn thành vào kho trễ

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `hoan_thanh` có `ghi_nhan_luc` trễ hơn `ket_thuc_luc` quá 120 phút, trong dữ liệu trích lúc `:ngay_trich` |
| Ngưỡng | 0 chuyến trễ quá 120 phút mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R10 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Steward dữ liệu chuyến đi |
| Phục vụ quyết định | Doanh thu ngày: chuyến vào kho trễ bị tính sang ngày chạy sau, nên số của ngày trước bị thiếu |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp theo khuôn DQ-R01 đến DQ-R06, ngưỡng 120 phút lấy theo `profile.py`; dpduc313 nhờ điền phần trước Ngày 5, ngưỡng, mức và hành động chờ dpduc313 duyệt · **Hành động khi trượt:** cảnh báo

### DQ-R11 · Chuyến bị ghi hai lần

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · mọi chuyến; đếm số dòng thừa khi một `chuyen_id` xuất hiện hơn một lần |
| Ngưỡng | 0 dòng thừa mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R11 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi |
| Phục vụ quyết định | Số chuyến và doanh thu theo kênh: chuyến lặp bị đếm hai lần ở bước 3 |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp theo khuôn DQ-R01 đến DQ-R06 khi dpduc313 nhờ điền phần trước Ngày 5; ngưỡng, mức và hành động chờ dpduc313 duyệt · **Hành động khi trượt:** cách ly

### DQ-R12 · Chuyến hoàn thành không có thanh toán

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `thanh_toan.so_tien` · chuyến `hoan_thanh` không có thanh toán `thanh_cong` nào; trừ chuyến giá 0 có mã khuyến mãi (ví dụ `FREE100`) vì chuyến miễn phí không cần thanh toán |
| Ngưỡng | 0 chuyến vi phạm mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R12 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu doanh thu |
| Phục vụ quyết định | Doanh thu theo kênh: chuyến hoàn thành không có thanh toán làm doanh thu thấp hơn số chuyến |

**Nguồn:** Claude Code (Claude Opus 5.5) nháp theo khuôn DQ-R01 đến DQ-R06 khi dpduc313 nhờ điền phần trước Ngày 5; ngưỡng, mức và hành động chờ dpduc313 duyệt · **Hành động khi trượt:** cảnh báo
