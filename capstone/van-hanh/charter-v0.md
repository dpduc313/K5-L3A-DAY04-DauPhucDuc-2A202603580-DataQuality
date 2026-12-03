# Charter quản trị dữ liệu CaseCo · v0 · Nhóm …

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): …
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): …
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): …
- Quy tắc mô tả do AI viết: …
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): …
- Nhịp rà lại catalog và glossary: …
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: …

## Lineage và chất lượng dữ liệu

- Owner chương trình chất lượng dữ liệu (chức danh): Chủ tịch hội đồng dữ liệu
- Owner từng CDE lấy từ `capstone/skills/caseco-dq-rule/references/owners.md`: Trưởng khối Vận hành cho các cột của `chuyen_di`, Trưởng khối Tài chính cho `thanh_toan.so_tien` và `thanh_toan.don_vi`. Custodian của mọi CDE là Trưởng Data Engineering.
- CDE trọng yếu và số quy tắc của mỗi CDE: `chuyen_di.gia_cuoc_vnd` 4 quy tắc (DQ-R01, DQ-R02, DQ-R10, DQ-R11); `chuyen_di.trang_thai` 2 (DQ-R03, DQ-R04); `chuyen_di.tai_xe_id` 2 (DQ-R05, DQ-R06); `chuyen_di.kenh` 1 (DQ-R07); `thanh_toan.don_vi` 1 (DQ-R08); `thanh_toan.so_tien` 2 (DQ-R09, DQ-R12). Tổng 12 quy tắc, phủ đủ sáu chiều, trong `capstone/chat-luong/quy-tac-cde.md`.
- Mức sự cố 1/2/3 và SLA khoanh vùng: mức 1 khoanh vùng trong 4 giờ (lỗi đã hoặc sắp làm sai một quyết định tiền bạc hay con người, hoặc lan ra cả một kênh); mức 2 trong 24 giờ (một phần dòng, cách ly được); mức 3 trong 72 giờ (lệch nhỏ, chỉ cảnh báo). Chi tiết từng quy tắc ở `capstone/chat-luong/sla.csv`.
- Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: chặn với DQ-R01 (giá trống), DQ-R03 (trạng thái ngoài miền) và DQ-R08 (đơn vị khác VND), vì các lỗi này làm sai thẳng doanh thu báo cáo và không cách ly từng dòng được mà số vẫn đúng. Cách ly với DQ-R02, DQ-R05, DQ-R06, DQ-R07, DQ-R09, DQ-R11, vì lỗi nằm ở một phần dòng, tách ra được để phần còn lại vẫn chạy. Chỉ cảnh báo với DQ-R04, DQ-R10 và DQ-R12, vì dữ liệu chưa sai giá trị mà chỉ trễ hoặc thiếu đối ứng, steward rà rồi xử lý sau.
- Lineage cột và thay đổi nguồn nguy hiểm nhất: [lineage-cot.md](../chat-luong/lineage-cot.md). Nguy hiểm nhất là hệ thống thanh toán đổi đơn vị `so_tien` mà kiểu cột không đổi, như HK02 ở tuần 48 (sự cố DQ-1): SUM ở bước 3 cộng lẫn hai đơn vị và dashboard doanh thu kênh `doi_tac` sai mà không có gì báo lỗi.
- Hợp đồng với bên cung cấp: số ngày báo trước khi đổi kiểu hoặc đơn vị: 14 ngày, theo [hop-dong-chat-luong.md](../chat-luong/hop-dong-chat-luong.md).
- Chi phí một lỗi theo quy tắc 1-10-100 (phòng ngừa, sửa, để lọt): ví dụ sự cố DQ-1, số ước lượng kèm giả định. Phòng ngừa khoảng 1 triệu đồng: 2 giờ công để thêm DQ-R08 và điều khoản đơn vị vào hợp đồng với HK02. Sửa sau khi đã vào kho khoảng 10 triệu đồng: 3 người (steward doanh thu, custodian, đầu mối HK02) mất một ngày để đối soát 15 thanh toán, nạp lại tuần 48 và báo lại số. Để lọt tới quyết định khoảng 100 triệu đồng trở lên: Giám đốc Kinh doanh đọc doanh thu kênh `doi_tac` thấp hơn thực tế rồi cắt ngân sách hoặc thưởng của kênh này trong một quý.
- Kết quả do trợ lý AI nháp được duyệt thế nào (skill caseco-dq-rule, caseco-dq-incident): trợ lý chỉ nháp trong câu trả lời, không tự ghi file. Thẻ quy tắc có dòng **Nguồn:** ghi công cụ và phần người duyệt đã chỉnh; ngưỡng ghi "(đề xuất, chờ owner duyệt)" cho tới khi owner duyệt. Owner chỉ lấy từ `owners.md`, không bao giờ là Data Engineering hay IT. Nhật ký sự cố do skill nháp thì steward duyệt trước khi lưu; nguyên nhân gốc phải dẫn dữ kiện, thiếu dữ kiện thì ghi "Cần hỏi thêm".
- Nhịp rà quy tắc và ngưỡng: mỗi tháng, steward xem số lần mỗi quy tắc trượt và số báo động giả, rồi đề xuất chỉnh ngưỡng. Mỗi quý, owner duyệt lại ngưỡng và mức sự cố. Rà ngay khi SQL pipeline đổi, khi hợp đồng đổi phiên bản, hoặc sau mỗi sự cố mức 1.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
