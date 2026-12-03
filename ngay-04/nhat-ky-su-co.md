# Nhật ký sự cố chất lượng dữ liệu · Cá nhân dpduc313

> Mỗi sự cố một mục, đánh mã DQ-1, DQ-2 theo thứ tự. Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.

### DQ-1 · Toàn bộ thanh toán của đối tác HK02 ghi sai đơn vị tiền

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | Chưa có quy tắc. Chiều Hợp lệ cho `thanh_toan.don_vi` và chiều Chính xác cho `chuyen_di.gia_cuoc_vnd` hiện chưa có quy tắc nào được duyệt |
| Phát hiện lúc, bởi | 2026-12-03 12:19 · Lập hồ sơ chất lượng tuần 48 bằng skill `caseco-dq-profile` (dữ liệu trích 2026-11-30 06:00) |
| Mức độ | 1 · Sai số tiền trên toàn bộ một kênh đối tác, đi thẳng vào doanh thu báo cáo |
| Owner | Trưởng khối Tài chính |
| SLA | Khoanh vùng trong 4 giờ |
| Ảnh hưởng | Báo cáo doanh thu tuần 48; đối soát công nợ với đối tác HK02; mọi chỉ số doanh thu theo kênh `doi_tac` |
| Trạng thái | mới |

**Dữ kiện:** **D1** 15/15 bản ghi trong `thanh_toan_tuan48.csv` thuộc đối tác HK02 ghi `don_vi = 'nghin_VND'`, không phải `VND` (dòng TT:10, 36, 56, 64, 76, 78, 133, 173, 192, 194, 205, 210, 244, 245, 271). **D2** Hai đối tác còn lại, TT03 (41 chuyến) và KS01 (38 chuyến), không có bản ghi nào sai đơn vị; lỗi chỉ nằm ở luồng của HK02. **D3** 4 trong 15 chuyến của HK02 còn ghi `chuyen_di.gia_cuoc_vnd` theo nghìn đồng (CX48150 = 105, CX48192 = 26, CX48230 = 90, CX48306 = 107); 11 chuyến còn lại ghi giá cước đúng VND (ví dụ CX48011 = 160000) trong khi thanh toán vẫn gắn nhãn `nghin_VND`, nên hai bảng mâu thuẫn đơn vị. **D4** Các bản ghi đã nằm trong file trích ngày 2026-11-30 và chỉ được phát hiện khi chạy hồ sơ chất lượng thủ công ngày 2026-12-03; không có cảnh báo nào chặn hay báo trước đó. **D5** (giả thuyết chưa kiểm) Dữ liệu chưa cho biết đây là lỗi cấu hình phía HK02, lỗi ánh xạ trường phía CaseCo hay khác biệt trong hợp đồng tích hợp.

**5 lần vì sao**

1. Vì sao doanh thu kênh đối tác tuần 48 có nguy cơ sai? Vì mọi thanh toán của HK02 mang đơn vị `nghin_VND`; nếu cộng thẳng `so_tien` cùng các bản ghi VND thì 11 chuyến bị tính sai gấp 1.000 lần (D1, D3).
2. Vì sao các bản ghi đó mang đơn vị `nghin_VND`? Vì luồng dữ liệu của riêng đối tác HK02 phát ra giá trị với đơn vị đó, trong khi hai đối tác khác dùng đúng VND (D1, D2).
3. Vì sao sai lệch đơn vị giữa hai bảng không bị bắt ngay trong luồng đó? Vì 11 bản ghi có giá cước VND đi kèm thanh toán `nghin_VND` vẫn được ghi nhận bình thường; không có bước đối chiếu đơn vị giữa `chuyen_di` và `thanh_toan` (D3).
4. Vì sao dữ liệu sai đơn vị đi được tới file trích dùng cho báo cáo? Vì không có kiểm soát chất lượng tự động nào trên `thanh_toan.don_vi` khi nạp; lỗi chỉ lộ ra khi có người chạy hồ sơ thủ công 3 ngày sau (D4).
5. Dừng ở lần thứ 4. Không đủ dữ kiện để trả lời vì sao bước kiểm soát đó chưa tồn tại: dữ liệu không cho biết hợp đồng tích hợp với HK02 quy định đơn vị gì, ai duyệt khi đối tác lên luồng, hay đã có ai đề xuất kiểm soát chưa (D5). Không đoán tiếp.

**Nguyên nhân gốc:** Quy trình kết nối đối tác chưa có bước chốt và kiểm đơn vị tiền tệ: đơn vị của `thanh_toan.don_vi` không được xác nhận khi luồng HK02 lên, và không có kiểm soát tự động nào chặn giá trị ngoài `VND` hay đối chiếu đơn vị giữa `chuyen_di` và `thanh_toan` trước khi dữ liệu vào báo cáo. Chưa chốt, chờ trả lời phần Cần hỏi thêm · **Nhánh xương cá:** quy trình

**Sửa ở nguồn:** Chốt với HK02 một đơn vị duy nhất là VND trong hợp đồng tích hợp, sửa ở phía phát dữ liệu để luồng gửi số tiền VND nguyên, rồi nạp lại tuần 48 từ nguồn. Không sửa tay file trích; đây là quyết định của owner · **Quy tắc mới:** (đề xuất, chờ owner duyệt) Hợp lệ · `thanh_toan.don_vi`: mọi thanh toán nạp trong ngày có `don_vi = 'VND'`, ngưỡng 0 dòng vi phạm mỗi ngày, đo bằng truy vấn đếm `thanh_toan` có `don_vi <> 'VND'` trên dữ liệu nạp tới `:ngay_trich`, chạy ngay sau mẻ nạp hằng ngày; trượt thì mở sự cố mức 1, báo Trưởng khối Tài chính. Chính xác · `chuyen_di.gia_cuoc_vnd`: chuyến `hoan_thanh` không có `ma_khuyen_mai` có giá cước ≥ 5.000 đồng, ngưỡng 0 chuyến vi phạm mỗi ngày, khớp DQ-R02 (skill đề xuất ≤ 0,5%, dpduc313 chỉnh); trượt thì mở sự cố mức 2, báo Trưởng khối Vận hành · **Cần hỏi thêm:** (1) Hợp đồng hoặc tài liệu tích hợp với HK02 quy định đơn vị tiền nào, từ bao giờ? Hỏi Trưởng khối Tài chính. (2) Luồng HK02 có bước nghiệm thu dữ liệu khi lên không, ai duyệt, có kiểm đơn vị không? Hỏi Trưởng khối Tài chính, kèm Trưởng Data Engineering (custodian) để biết luồng nạp hiện kiểm những gì. (3) Giá cước từ 26 đến 107 đồng ở 4 chuyến (D3) là ghi theo nghìn đồng hay có nghĩa nghiệp vụ khác? Hỏi Trưởng khối Vận hành. (4) Lỗi có từ trước tuần 48 không, báo cáo doanh thu các tuần trước đã dùng số nào? Hỏi Steward dữ liệu doanh thu. (5) Phía HK02 có đổi cấu hình hay phiên bản tích hợp gần đây không? Hỏi đội vận hành ứng dụng và đầu mối kỹ thuật của đối tác HK02.

**Nguồn:** skill `caseco-dq-incident` trong Antigravity, Opus 5 (Low), phiên chặng 2 lần 1 (`ngay-04/evidence/dq1-incident.png`); Claude Code (Claude Opus 5.5) chuyển sang khuôn nhật ký, giữ nguyên nội dung; dpduc313 duyệt và chỉnh ngưỡng quy tắc giá cước về 0 chuyến cho khớp DQ-R02.
