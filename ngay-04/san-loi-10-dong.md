# Phiếu săn lỗi · 10 dòng · Chu trình 1 · Cá nhân dpduc313

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | — | Đủ cột; `kenh`, `trang_thai` hợp lệ; 08:02 < 08:31 < 08:32; giá 64000 | — |
| 2 | CX1002 | Lỗi | Đầy đủ | `gia_cuoc_vnd` trống ở chuyến `hoan_thanh` | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | `kenh = 'Doi tac'` không thuộc {ung_dung, doi_tac, doanh_nghiep} | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | `ket_thuc_luc` 08:05 sớm hơn `dat_luc` 08:20 | Data Science |
| 5 | CX1005 | Lỗi | Kịp thời | `ghi_nhan_luc` 2026-11-25 10:15, trễ khoảng 3 ngày so với `ket_thuc_luc` 2026-11-22 09:01 | Tài chính |
| 6 | CX1005 | Lỗi | Duy nhất | `chuyen_id` CX1005 lặp lại dòng 5, cùng tài xế, giờ và giá | Tài chính |
| 7 | CX1007 | Lỗi | Chính xác | `gia_cuoc_vnd = 47`, có thể ghi theo nghìn đồng (47.000) | Tài chính |
| 8 | CX1008 | Lỗi | Hợp lệ | `tai_xe_id = 'TX0023-B'` không theo dạng TX + 4 chữ số | Data Science |
| 9 | CX1009 | Lỗi | Chính xác | `ket_thuc_luc` 2026-12-22 09:05, chuyến kéo dài 30 ngày, có thể gõ nhầm tháng | Data Science |
| 10 | CX1010 | Lỗi | Hợp lệ | `gia_cuoc_vnd = -45000` âm | Tài chính |

**Cặp chấm chéo là:** không có vì bài làm cá nhân; phiếu được đối chiếu với đầu ra P1 của skill `caseco-dq-profile` (`capstone/skills/kiem-thu.md`).
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** dòng 9 có thể xếp Nhất quán (thứ tự thời gian) hoặc Chính xác. Chốt Chính xác vì `dat_luc` < `ket_thuc_luc` < `ghi_nhan_luc` vẫn đúng thứ tự, chỉ giá trị ngày kết thúc sai so với thực tế (chuyến 30 ngày).
