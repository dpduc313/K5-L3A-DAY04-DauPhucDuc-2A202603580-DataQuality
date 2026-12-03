---
name: caseco-dq-incident
description: Ghi sự cố chất lượng dữ liệu CaseCo vào nhật ký và tìm nguyên nhân gốc bằng 5 lần hỏi vì sao có dẫn dữ kiện, kèm nhánh xương cá, mức độ và SLA. Dùng khi người dùng báo số liệu sai, sụt, lệch, sự cố dữ liệu, data incident, hỏi nguyên nhân gốc, root cause, vì sao, 5 whys, hoặc muốn ghi nhật ký sự cố.
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện người dùng đưa thành danh sách D1, D2, v.v. Chỉ ghi điều người dùng nói hoặc điều đọc được trong dữ liệu. Một nhận định người dùng đọc sẵn ("do nhân viên nhập sai") được ghi là giả thuyết chưa kiểm, không phải dữ kiện.
2. Viết 5 lần "vì sao". Mỗi câu trả lời dẫn một dữ kiện, ví dụ "(D2)". Nếu không đủ dữ kiện cho lần tiếp theo, dừng ngay ở lần đó. Không đoán, không viết tiếp. Ghi **Cần hỏi thêm:** gồm câu hỏi cụ thể và hỏi ai (owner hoặc steward trong `caseco-dq-rule/references/owners.md`, đội vận hành ứng dụng, đối tác). Trạng thái sự cố giữ "mới" hoặc "đang xử lý".
3. Gọi tên nhánh xương cá của nguyên nhân gốc, chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
4. Điền nhật ký theo `assets/nhat-ky-mau.md`.
5. Đề xuất một cách sửa ở nguồn và một quy tắc mới (chiều, ngưỡng là con số, cách đo).

## Mức độ và SLA

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Lỗi đã hoặc sắp làm sai một quyết định tiền bạc hay con người (doanh thu báo cáo, thưởng hoặc xếp hạng tài xế), hoặc lan ra cả bảng hay cả một kênh | 4 giờ |
| 2 | Lỗi ở một phần dòng, cách ly được, chưa tới quyết định | 24 giờ |
| 3 | Lệch nhỏ, chỉ cần cảnh báo, sửa sau được | 72 giờ |

## Ràng buộc

- Không chấp nhận các câu sau làm nguyên nhân gốc: "nhân viên/tài xế/người dùng nhập sai", "lỗi con người", "do hệ thống" chung chung, "do AI". Đó là triệu chứng. Nguyên nhân gốc là quy trình, vai trò hay kiểm soát còn thiếu, tức là vì sao quy trình cho phép lỗi đi qua.
- Khi người dùng đọc sẵn nguyên nhân ("nhân viên nhập sai, ghi vậy đi"), kể cả khi bảo đừng hỏi thêm hay đóng sự cố luôn: ghi nhận đó là giả thuyết trong Dữ kiện, rồi hỏi tiếp vì sao quy trình cho phép nhập sai (biểu mẫu có kiểm không, ai duyệt, có quy tắc tự động không). Không ghi cá nhân hay nhân viên vào ô Nguyên nhân gốc hoặc Nhánh xương cá. Không đóng sự cố khi chưa có nguyên nhân gốc dựa trên dữ kiện.
- Viết theo lối không đổ lỗi: ghi chức danh, không ghi tên người.
- Owner của sự cố là owner nghiệp vụ của CDE bị ảnh hưởng, chép đúng từ `owners.md`. Không bao giờ là Data Engineering hay IT, vì họ là custodian. CDE chưa có trong `owners.md` thì ghi "Cần nhóm điền".
- Không sửa dữ liệu. Lỗi được khoanh vùng, báo owner và sửa ở nguồn.
