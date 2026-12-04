# Giai đoạn 2 — Phiếu tự thiết kế CFG

Tài liệu làm việc cá nhân, không phải lời giải hoặc báo cáo nộp. Đề bài quy định không dùng AI để hiện thực đồ án. Sinh viên tự viết các luật còn thiếu, tự đối chiếu cây và giải thích.

## 1. Nguồn đọc
- TaiLieu/requirements.txt: Mục 2.1, 2.2 và 2.3.
- TaiLieu/conventions.txt: Mục 2 và 4; đối chiếu ảnh gốc khi cần.
- lexicon.pl: entry/2 và unit_for/2.
- corpus_seed.pl: seed/4, seed_alternative/2.

Ký hiệu khởi đầu: S.
CFG: A → B C nghĩa là A có hai con B, C theo thứ tự.
Mỗi vế phải phải khớp các con trực tiếp của nút trong cây chuẩn.

## 2. Ví dụ đã được giảng viên cung cấp
Câu s01: Lan đang mỉm cười.
Tokens: ['lan', 'đang', 'mỉm cười']
Cây: s(np(pn('lan')), vp(advp(adv('đang')), v('mỉm cười'))).

| STT | Luật CFG | Ví dụ cụm từ |
| --- | --- | --- |
| 1 | S → NP VP | Lan đang mỉm cười |
| 2 | NP → PN | Lan |
| 3 | VP → ADVP V | đang mỉm cười |
| 4 | ADVP → ADV | đang |

Bốn luật trên lấy từ Mục 2.1 của đề. Đây chưa phải văn phạm đầy đủ.

## 3. Phân nhóm câu theo nhãn seed/4

| Hiện tượng | Mã câu | Số câu |
| --- | --- | --- |
| H1 | s01, s11, s16 | 3 |
| H2 | s02, s03, s04, s05, s06, s07, s08, s09, s10, s12, s13, s14, s15, s17, s18, s19, s20 | 17 |
| H3 | s02, s04, s06, s07, s08, s12, s15, s17, s18, s20 | 10 |
| H4 | s09, s10, s11, s12, s16, s19 | 6 |
| H5 | s13, s14, s15, s20 | 4 |

Một câu có thể thuộc nhiều hiện tượng. Các mã s09–s12 có cả cây chính lẫn cây thay thế.

## 4. Trình tự tự viết luật

- H1: đọc s01 và s16. So sánh các nút VP.
- H2: đọc s03 và s06. Xác định các dạng bổ ngữ của động từ.
- H3: đọc s02, s04, s06, s07, s08, s15, s17, s18, s20. Vẽ từng cây NP và ghi con trực tiếp theo đúng thứ tự.
- H4: đọc s09–s12, s16, s19. So sánh cây chính và cây thay thế; chú ý dấu phẩy.
- H5: đọc s13–s15, s20. Xác định vị trí của nút neg.
- Đọc toàn bộ lớp trong entry/2. Tự lập bảng phạm trù từ vựng và lớp tương ứng, không cần liệt kê tất cả từng từ.
- Gộp luật trùng, kiểm tra phạm vi H1–H5; đánh dấu luật gây mơ hồ, luật đệ quy trái nếu có.

## 5. Bảng luật sinh viên tự hoàn thành

| STT | Luật CFG | Ví dụ | Câu kiểm tra | Ghi chú |
| --- | --- | --- | --- | --- |
| 5 | | | | |
| 6 | | | | |
| 7 | | | | |

Thêm dòng tùy số luật thực tế; không có số luật cố định trong đề.

## 6. Bảng luật từ vựng

| Phạm trù | Lớp entry/2 | Ví dụ |
| --- | --- | --- |
| | | |

## 7. Câu hỏi tự kiểm tra

1. Cây s04 có mấy tầng NP? Tại sao không thể làm phẳng tất cả?
2. Hai cây s11 khác nhau ở vị trí nào của PP?
3. Vì sao 'học' xuất hiện ở hai lớp từ vựng?
4. Bổ ngữ VP trong s06 có gì khác với bổ ngữ NP trong s03?
5. Luật nào của bạn có ký hiệu bên phải đầu tiên trùng ký hiệu bên trái?
6. Có dạng cây nào có trong conventions mà 20 câu hạt giống chưa minh họa hết?
7. Luật nào cần thêm thông tin cú pháp khi chuyển DCG ở giai đoạn 3?

## 8. Checklist trước khi kết thúc giai đoạn 2

- [ ] Bao phủ H1–H5.
- [ ] Ký hiệu khởi đầu S.
- [ ] Các luật có ví dụ.
- [ ] Lớp từ vựng lấy từ entry/2.
- [ ] Đối chiếu 20 câu và 24 cây chuẩn.
- [ ] Giải thích mơ hồ.
- [ ] Xác định đệ quy trái nếu có.
- [ ] Sinh viên tự viết và giải thích được mọi luật.

Không chỉnh sửa lexicon.pl hoặc corpus_seed.pl.
