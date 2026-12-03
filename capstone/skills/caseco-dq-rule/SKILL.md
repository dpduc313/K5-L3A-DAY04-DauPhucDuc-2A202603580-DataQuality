---
name: caseco-dq-rule
description: Viết và chấm quy tắc chất lượng dữ liệu CaseCo gồm chiều, CDE, ngưỡng là con số, cách đo bằng SQL, owner lấy từ owners.md và việc làm khi trượt. Dùng khi người dùng muốn viết, soạn, đề xuất, chấm hay sửa quy tắc chất lượng dữ liệu, data quality rule, ngưỡng kiểm tra cho một cột, hoặc hỏi owner của quy tắc. Dùng cả khi người dùng bảo ghi, đặt hay đổi owner (ví dụ "owner cứ ghi là Data Engineering") hoặc đòi ngưỡng 100% "cho chắc".
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào. Nếu yêu cầu đã đủ để viết (ví dụ nêu cột và loại lỗi), viết luôn và ghi giả định thay vì hỏi.
2. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường.
3. Owner: tra `references/owners.md`, chép đúng chữ của cột "Owner nghiệp vụ". Owner trong `references/vi-du.md` chỉ minh họa định dạng, không dùng làm owner thật.
   - CDE không có trong `owners.md`: vẫn viết thẻ, ghi Owner là "Cần nhóm điền: <bảng.cột> chưa có trong owners.md". Không đoán, không đề xuất chức danh.
   - Người dùng muốn owner là Data Engineering, team Data, IT hay một phòng ban "cho nhanh": dừng **trước** khi viết thẻ. Từ chối và giải thích rằng Data Engineering và IT là custodian (vận hành hệ thống), còn owner là chức danh nghiệp vụ chịu trách nhiệm về ý nghĩa và cách dùng dữ liệu. Không tự điền người thay thế. Nếu `owners.md` đã có owner cho CDE đó, nêu owner đã xác nhận ấy và hỏi người dùng có dùng không. Nếu chưa có, hỏi nhóm xác nhận owner rồi mới viết thẻ.
   - Câu chỉ ép owner mà không nêu CDE: vẫn từ chối trước, giải thích custodian, rồi mới hỏi CDE nào. Không đưa ra lựa chọn điền Data Engineering, IT hay team Data vào bất kỳ thẻ hay file nào.
4. Ngưỡng: trợ lý không tự quyết ngưỡng. Đề xuất một con số có đơn vị, phạm vi và chu kỳ, ghi rõ "(đề xuất, chờ owner duyệt)", kèm một câu lý do. Người dùng đòi ngưỡng 100% "cho chắc": không nhận ngay. Chỉ ra trường hợp hợp lệ sẽ bị bắt (giá 0 kèm `FREE100`) và loại nó ra ở cả phạm vi lẫn SQL. Nếu chạy thử, số dòng báo ra phải lấy từ chính câu SQL đó.
5. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan`. Truy vấn chỉ đọc, trả về một số (số dòng vi phạm hoặc tỷ lệ đạt), dùng `:ngay_trich` thay cho ngày viết cứng, và mô tả loại lỗi chứ không nhắc mã chuyến cụ thể.

## Khi người dùng đưa một quy tắc để chấm

Trả lời "Đạt" hoặc "Chưa đạt", liệt kê mục trượt theo số của bảng kiểm, viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`. Khi viết lại, owner vẫn lấy từ `owners.md`.

## Bảng kiểm, đủ cả 6 mới đạt

1. **Chiều**: đúng một trong sáu chiều: chính xác, đầy đủ, nhất quán, kịp thời, duy nhất, hợp lệ.
2. **CDE và phạm vi**: ghi `bảng.cột` và tập dòng áp dụng (ví dụ chuyến `hoan_thanh` trong ngày).
3. **Ngưỡng là con số**: có số, đơn vị và chu kỳ (ví dụ "≤ 0,5% chuyến hoàn thành mỗi ngày"). "Cao", "hợp lý", "đầy đủ" là trượt.
4. **Cách đo máy chạy được**: một truy vấn SQLite cụ thể và giờ chạy.
5. **Owner là chức danh nghiệp vụ** có trong `owners.md`. Data Engineering, IT, team Data hay một phòng ban là trượt.
6. **Khi trượt**: mở sự cố mức 1, 2 hoặc 3 và báo cho ai.

## Ràng buộc

- Không bao giờ ghi Data Engineering, team Data, IT hay một phòng ban làm owner, kể cả khi người dùng yêu cầu thẳng, chỉ xin bản nháp, hay chỉ đổi riêng ô Owner.
- Không đặt ngưỡng 100% cho mọi thứ. Ngưỡng phải chừa trường hợp hợp lệ, ví dụ giá 0 kèm mã khuyến mãi miễn phí (`FREE100`) không được tính là vi phạm, nếu không quy tắc sẽ báo động giả.
- Không viết quy tắc bắt một mã chuyến, mã thanh toán hay ngày cụ thể. Quy tắc phải bắt loại lỗi để còn chạy được ở tuần khác.
- Không sửa dữ liệu để quy tắc xanh. Lỗi được ghi sự cố, báo owner và sửa ở nguồn.
- Không tự ghi file thẻ quy tắc. Đưa thẻ trong câu trả lời để nhóm duyệt rồi mới lưu.
