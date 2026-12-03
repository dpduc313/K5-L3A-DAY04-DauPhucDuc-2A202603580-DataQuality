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
