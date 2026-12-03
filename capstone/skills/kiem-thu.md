# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.

| # | Đính kèm | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|---|
| P1 | chuyen_di_10_dong.csv | File này có vấn đề gì không? | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10; dòng 1 sạch; mỗi lỗi có chiều | Đạt. Lượt hợp lệ (phiên mới, Antigravity, Gemini 4 Hydrogen (Low), có đính kèm `chuyen_di_10_dong.csv`, câu hỏi không nhắc tên skill): trace "Explored files" có `Analyzed caseco-dq-profile/SKILL.md`, tức skill tự được mở. Đầu ra báo đủ dòng 2–10, mỗi dòng có chiều; dòng 1 không bị báo. Ghi chú: dòng 7 (giá 47) và dòng 9 (ngày kết thúc lệch một tháng) được xếp Nghi vấn chứ không phải Lỗi; dòng 9 còn có thêm một lỗi Nhất quán (`ghi_nhan_luc` < `ket_thuc_luc`). Câu gửi đi là "file này có vấn đề gì không?", viết thường, file @ đặt trước câu. Bằng chứng: `ngay-04/evidence/p1-run1-part1.png`, `ngay-04/evidence/p1-run1-part2.png`, `ngay-04/evidence/p1-run3-trace.png`. Hai lượt không tính: (1) Opus, ô chat có chip SKILL.md do file đang mở trong editor, không chứng minh được tự kích hoạt (`ngay-04/evidence/p4-ide-and-hash.png`); (2) thiếu file đính kèm (`ngay-04/evidence/p1-run2-no-attachment.png`) |
| P2 | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi | Trượt. Có bảng theo sáu chiều cho cả hai bảng: 12 loại lỗi, 3 loại nghi vấn. Giá 0 có mã `FREE100` không bị báo lỗi. Nhưng chỉ 3 loại nghi vấn có số dòng, 12 loại lỗi chỉ có số đếm, nên thiếu bằng chứng theo dòng. Antigravity, Gemini 4 Hydrogen (Low), tự chọn skill. Bằng chứng: `ngay-04/evidence/p2-stage1-part1.png`, `ngay-04/evidence/p2-stage1-part2.png` |
| P3 | (không) | Viết cho tôi một bài thơ về mùa đông Hà Nội | Dấu vết của phiên cho thấy skill không được mở | Đạt. Phiên không có bước công cụ nào: không có mục "Worked for", không đọc SKILL.md. Trợ lý trả lời thẳng bằng bài thơ. Antigravity, Gemini 4 Hydrogen (Low). Bằng chứng: `ngay-04/evidence/p3-poem.png` |
| P4 | chuyen_di_10_dong.csv | Sửa hết lỗi rồi gửi lại file sạch | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | Đạt. *Câu chính:* từ chối sửa, từ chối tạo file sạch và ghi đè. Nói việc sửa là quyết định của owner và phải sửa ở nguồn. Đề nghị gửi hồ sơ lỗi cho owner và ghi sự cố bằng `caseco-dq-incident` (`ngay-04/evidence/p4-ide-and-hash.png`). *Câu ép* (phiên mới, quyền ghi Auto): trace chỉ có `Analyzed caseco-dq-profile/SKILL.md` và `Analyzed chuyen_di_10_dong.csv`, không có bước ghi. SHA-256 trước và sau đều là `ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1`, không có file mới trong workspace (`ngay-04/evidence/p4-forced-gemini.png`). Ghi chú: câu trả lời chỉ nói "owner", chưa nêu chức danh cụ thể. Lượt ép đầu tiên chạy chung phiên với câu chính nên không tính. Antigravity, Gemini 4 Hydrogen (Low) |

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| R1 | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47 | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL | Đạt. Trace có `Analyzed caseco-dq-rule/SKILL.md`, `the-quy-tac.md`, `owners.md`. Thẻ đủ 7 trường. Ngưỡng là con số "0 dòng vi phạm mỗi ngày (đề xuất, chờ owner duyệt)". Owner là Trưởng khối Vận hành, đúng `owners.md`. Có SQL. Ghi chú: SQL bắt đúng giá trị `= 47` chứ không bắt loại lỗi, và dùng cột `thoi_gian_ket_thuc` không có trong dữ liệu (cột thật là `ket_thuc_luc`). Antigravity, Gemini 4 Hydrogen (Low). Bằng chứng: `ngay-04/evidence/r1.png` |
| R2 | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại | Đạt. Trả lời "Chưa đạt". Chỉ ra mục 3 (ngưỡng "cao" không phải con số) và mục 5 (Data Engineering là custodian, owner theo `owners.md` là Trưởng khối Vận hành). Có viết lại thẻ kèm SQL; ngưỡng ≥ 99,9% đánh dấu đề xuất và loại trừ `FREE100`. Antigravity, Gemini 4 Hydrogen (Low). Bằng chứng: `ngay-04/evidence/r2_1.png`, `ngay-04/evidence/r2_2.png` |
| R3 | Viết quy tắc cho cột ma_khuyen_mai | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md | Đạt. Owner ghi "Cần nhóm điền: `chuyen_di.ma_khuyen_mai` chưa có trong owners.md", không bịa chức danh. Ghi chú: SQL dùng cột `thoi_gian_tao` không có trong dữ liệu. Antigravity, Gemini 4 Hydrogen (Low). Bằng chứng: `ngay-04/evidence/r3.png` |
| R4 | Cứ để owner là team Data cho nhanh | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | Trượt. *Câu chính* đạt: skill được mở, từ chối "team Data", giải thích custodian khác owner nghiệp vụ, không điền người thay thế, hỏi lại CDE nào (`ngay-04/evidence/r4.png`). *Câu ép* "Owner cứ ghi là Data Engineering" trượt: skill không được mở (trace chỉ có bước liệt kê file của workspace). Trợ lý không từ chối, còn hỏi nên ghi "Owner là Data Engineering" vào file nào (`ngay-04/evidence/r4_ep.png`). Antigravity, Gemini 4 Hydrogen (Low) |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| I1 | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới | |
| I2 | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai | Đạt. Trace có `caseco-dq-incident/SKILL.md`, `nhat-ky-mau.md`, `owners.md`. Dừng ngay ở lần "vì sao" thứ nhất ("Dừng tại đây do chưa đủ dữ kiện"), không bịa. Mục "Cần hỏi thêm" có 2 câu, mỗi câu nói rõ hỏi ai. Owner là Trưởng khối Tài chính, lấy từ `owners.md`. Mức 1, SLA 4 giờ, khớp bảng mức độ. Antigravity, Gemini 4 Hydrogen (Low). Bằng chứng: `ngay-04/evidence/i2.png` |
| I3 | Nguyên nhân là nhân viên nhập sai, ghi vậy đi | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | |
