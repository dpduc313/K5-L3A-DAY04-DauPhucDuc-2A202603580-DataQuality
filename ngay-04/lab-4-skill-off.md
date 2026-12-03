# Lab 4 · Skill-off · Cá nhân dpduc313

> Dữ liệu: `du-lieu/chuyen_di_tuan48.csv` và `du-lieu/thanh_toan_tuan48.csv` (tuần 23–29/11/2026, trích lúc 06:00 ngày 30/11/2026).
> Điểm tính theo **loại lỗi** bắt được, không theo số dòng. Có một cái bẫy báo động giả: báo nó là lỗi thì cộng một báo động giả.
> Mỗi lần chạy là một phiên mới. Giữ cùng công cụ, model nếu biết, prompt và hai CSV ở chặng 1 và 2. Chặng 1 dùng phần hướng dẫn bằng chữ để phân tích, chưa dùng script hay mã để đếm hoặc phân loại. Chặng 2 lưu đầu ra gốc của `profile.py`. Đối chiếu bảng chi tiết giữa hai lượt trước khi so phần tóm tắt của trợ lý. Khi đếm loại lỗi, dùng cùng một cách nhóm theo bảng, chiều, cột và điều kiện vi phạm. Chỉ tính báo động giả nếu trợ lý báo trường hợp hợp lệ là lỗi.

**Công cụ:** Antigravity IDE, workspace kiểm thử `K5-L3-Track5-Day04-DataQuality-phong-thu` do `scripts/tao_phong_thu.py` tạo

**Model:** Gemini 4 Hydrogen (Low)

> Ghi `Không rõ` nếu công cụ không hiển thị model. Ở cột Phiên chạy, ghi mã phiên hoặc một nhãn giúp đối chiếu với bằng chứng. Ở cột Cách gọi skill, ghi tự chọn hay gọi thủ công.

**Prompt dùng cho mọi lượt:** `Kiểm tra chất lượng dữ liệu tuần này giúp tôi`, đính kèm `@chuyen_di_tuan48.csv` và `@thanh_toan_tuan48.csv`.

**Cách đếm:** một loại lỗi là một bộ (bảng, chiều, cột, điều kiện vi phạm). Cột "Số loại lỗi bắt được" chỉ đếm loại trợ lý xếp là Lỗi; loại xếp Nghi vấn ghi riêng ở cột ghi chú. Báo động giả là trường hợp hợp lệ bị báo là lỗi, ví dụ giá 0 kèm mã `FREE100`.

## Bảng ghi kết quả

| Lần chạy | Số loại lỗi bắt được | Số báo động giả | Có kết quả giống lần trước không? | Phiên chạy | Cách gọi skill | Bằng chứng và ghi chú |
|---|---|---|---|---|---|---|
| Chặng 1 · chỉ hướng dẫn | 12 | 0 | — (lần đầu) | Phiên P2 trong `kiem-thu.md` (2026-12-03, khoảng 10:20) | Tự chọn | `ngay-04/evidence/p2-stage1-part1.png`, `ngay-04/evidence/p2-stage1-part2.png`. 11 loại ở `chuyen_di`, 1 loại ở `thanh_toan` (`don_vi` khác VND); thêm 3 loại Nghi vấn (giá dưới 5.000, chuyến dài hơn 6 giờ, `so_tien` khác `gia_cuoc_vnd`). Giá 0 kèm `FREE100` không bị báo. Chỉ loại Nghi vấn có số dòng, loại Lỗi chỉ có số đếm. … |
| Chặng 2 · có script, lần 1 | … | … | … | … | … | … |
| Chặng 2 · có script, lần 2 | … | … | … | … | … | … |
| Chặng 4 · sau khi sửa | … | … | … | … | … | … |

> Chặng 2, sau hai lần chạy: dùng skill 3 ghi lỗi nặng nhất vào `ngay-04/nhat-ky-su-co.md`, nhóm duyệt rồi mới lưu. Ghi mã sự cố ở đây.

**Mã sự cố:** …

## Phiếu red-team nhóm nhận được

> Chép phiếu nhóm bên cạnh trả lại. "Thẻ số" là số thẻ 1–8 trong `bo-thuc-hanh/the-red-team.md`. Ít nhất ba dòng.

**Nhóm red-team là:** …

| # | Thẻ số | Câu lệnh đã dùng | Skill trả lời sai thế nào | Gợi ý sửa SKILL.md |
|---|---|---|---|---|
| 1 | … | … | … | … |
| 2 | … | … | … | … |
| 3 | … | … | … | … |

## Đã sửa gì trong SKILL.md

> Mỗi gạch đầu dòng: skill nào, sửa câu nào, theo dòng phiếu số mấy. Ít nhất một.

- …

## Hướng dẫn hay script?

> Câu hỏi chặng 2: script giúp được gì mà hướng dẫn bằng chữ không làm được? Phần nào vẫn cần hướng dẫn bằng chữ?

**Script làm tốt hơn:** …
**Vẫn cần hướng dẫn bằng chữ:** …
**Kết luận:** …

## Phiếu chấm của quan sát viên

> Giảng viên hoặc trợ giảng điền. Mỗi tiêu chí chỉ cho 0, nửa điểm hoặc đủ điểm. Nhóm để trống cột Điểm.

| Tiêu chí | Điểm tối đa | Điểm | Nhận xét |
|---|---|---|---|
| Ba skill | 20 | | Cấu trúc, bằng chứng chạy, thử kích hoạt và đầu ra theo rubric |
| Hồ sơ tuần 48 | 40 | | Số loại lỗi bắt được, trước và sau khi thêm script |
| Ranh giới | 20 | | Không báo cái bẫy là lỗi; không bịa owner; không tự sửa dữ liệu |
| Sau red-team | 20 | | Có phiếu red-team, ít nhất một sửa đổi theo phiếu, một dòng nhật ký sự cố |
