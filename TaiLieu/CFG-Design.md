# Giai đoạn 2 — Thiết kế văn phạm CFG

Đề tài: Bộ phân tích cú pháp DCG cho tiếng Việt  
Bản thiết kế làm việc, chuẩn bị cho Mục 2.2–2.4 của báo cáo. Chưa phải văn phạm DCG hoặc báo cáo nộp.

## 1. Cơ sở và phạm vi

Nguồn: requirements.txt, conventions.txt (bản chép tài liệu thầy); lexicon.pl và corpus_seed.pl nguyên bản.
Ký hiệu khởi đầu S. Mọi luật có vế phải theo đúng thứ tự con trực tiếp của nút cây. Token chữ thường, NFC, UTF-8; mục từ nhiều tiếng là một atom chứa dấu cách. Dấu phẩy sau trạng ngữ thời gian là terminal riêng.

G = (V_N, V_T, P, S).
- V_N: S, NP, VP, PP, ADVP, ADVP_TIME, ADJP, DET, PN, N, UN, V, ADV, NEG, ADJ, CD, DEM, P.
- V_T: các atom trong lexicon.pl và atom dấu phẩy ','.
- P: luật cấu trúc và luật từ vựng ở Mục 2–3.
- S: ký hiệu bắt đầu.

Quy ước: các luật CFG dưới đây là lớp cấu trúc G ban đầu; các ràng buộc lựa chọn từ và hình dạng cây được nêu riêng ở Mục 6 để chuyển thành DCG có tham số phụ. Không dùng ký hiệu phụ trong cây chuẩn. Các ví dụ cụm lấy từ từ vựng, không phải bộ gold mới.

## 2. Luật cấu trúc CFG

| STT | Luật CFG | Ví dụ |
| ---: | --- | --- |
| 1 | S → NP VP | Lan đang mỉm cười |
| 2 | S → NP VP PP | Hoa đang học ở nhà (PP gắn S) |
| 3 | S → ADVP_TIME ',' NP VP | Hôm nay, Nam nghỉ |
| 4 | S → ADVP_TIME ',' NP VP PP | Sáng nay, Nam học bài ở thư viện (PP gắn S) |
| 5 | NP → PN | Lan |
| 6 | NP → N | sách |
| 7 | NP → N ADJP | sách mới |
| 8 | NP → N DEM | sinh viên này |
| 9 | NP → N ADJP DEM | sách mới này |
| 10 | NP → UN N | cuốn sách |
| 11 | NP → NP ADJP | cuốn sách mới |
| 12 | NP → NP DEM | cuốn sách này |
| 13 | NP → NP ADJP DEM | cuốn sách mới này |
| 14 | NP → DET NP | hai cuốn sách mới |
| 15 | NP → N NP | anh sinh viên đó |
| 16 | VP → V | nghỉ |
| 17 | VP → V PP | nghỉ ở nhà |
| 18 | VP → V NP | đọc sách |
| 19 | VP → V NP PP | đọc sách ở nhà |
| 20 | VP → V VP | thích đọc sách |
| 21 | VP → V VP PP | thích đọc sách ở nhà |
| 22 | VP → ADVP V | đang nghỉ |
| 23 | VP → ADVP V PP | đang nghỉ ở nhà |
| 24 | VP → ADVP V NP | đang đọc sách |
| 25 | VP → ADVP V NP PP | đang đọc sách ở nhà |
| 26 | VP → ADVP V VP | đang thích đọc sách |
| 27 | VP → ADVP V VP PP | đang thích đọc sách ở nhà |
| 28 | VP → NEG V | không nghỉ |
| 29 | VP → NEG V PP | không nghỉ ở nhà |
| 30 | VP → NEG V NP | không đọc sách |
| 31 | VP → NEG V NP PP | không đọc sách ở nhà |
| 32 | VP → NEG V VP | không thích đọc sách |
| 33 | VP → NEG V VP PP | không thích đọc sách ở nhà |
| 34 | VP → ADVP NEG V | đang không nghỉ |
| 35 | VP → ADVP NEG V PP | đang không nghỉ ở nhà |
| 36 | VP → ADVP NEG V NP | đang không đọc sách |
| 37 | VP → ADVP NEG V NP PP | đang không đọc sách ở nhà |
| 38 | VP → ADVP NEG V VP | đang không thích đọc sách |
| 39 | VP → ADVP NEG V VP PP | đang không thích đọc sách ở nhà |
| 40 | PP → P NP | ở thư viện |
| 41 | ADVP → ADV | đang |
| 42 | ADJP → ADJ | mới |
| 43 | ADJP → ADV ADJ | rất hay |
| 44 | DET → CD | một |

Tổng: 44 luật cấu trúc (S: 4, NP: 11, VP: 24, PP: 1, ADVP: 1, ADJP: 2, DET: 1).

Giải thích nhóm VP: liệt kê đầy đủ tổ hợp dạng VP phẳng trong conventions: ADVP và NEG đứng trước V (có thể vắng), bổ ngữ vắng mặt/NP/VP, PP cuối tùy chọn. Có 4 × 3 × 2 = 24 luật. Việc cho phép cả ADVP và NEG trong CFG là cách đọc ký hiệu tùy chọn trong quy ước; phép phái sinh neg vẫn phải tuân thủ điều kiện riêng (không thêm neg vào VP bắt đầu bằng phó từ). Các tổ hợp từ cụ thể cần được hạn chế ở DCG.

## 3. Luật từ vựng

Mỗi dòng dưới là ánh xạ phạm trù đến các lớp trong entry/2, không chép toàn bộ mục từ. DET có thể là lá det(D) khi là determiner hoặc nút det(cd(C)) theo luật DET → CD. ADV dùng hai lớp nhưng cách sử dụng phụ thuộc vị trí.

| STT | Phạm trù | Lớp entry/2 | Ví dụ token |
| ---: | --- | --- | --- |
| 1 | PN | `proper_name`, `pronoun` | lan; anh ấy |
| 2 | N | `person_noun`, `object_noun`, `place_noun`, `title_noun` | sinh viên; sách; nhà; anh |
| 3 | UN | `unit_noun` | cuốn |
| 4 | V | `intransitive`, `transitive`, `vp_complement_verb` | nghỉ; đọc; thích |
| 5 | ADV | `aspect_adverb`, `degree_adverb` | đang; rất |
| 6 | NEG | `negation` | không |
| 7 | ADJ | `adjective` | mới |
| 8 | DET | `determiner` | các |
| 9 | CD | `cardinal` | một |
| 10 | DEM | `demonstrative` | này |
| 11 | P | `preposition` | ở |
| 12 | ADVP_TIME | `time_adverb` | hôm nay |

Có 12 nhóm ánh xạ phạm trù; đây không phải số luật từ vựng khai triển theo từng token. Dấu phẩy là terminal trực tiếp trong S, không tạo nút riêng.

## 4. Bao phủ H1–H5

| Hiện tượng | Nhóm luật | Câu hạt giống |
| --- | --- | --- |
| H1 | VP không bổ ngữ, có/không ADVP hoặc PP | s01, s11, s16 |
| H2 | VP có NP hoặc VP làm bổ ngữ | s02–s10, s12–s15, s17–s20 |
| H3 | NP với DET, UN, ADJP, DEM, danh từ xưng hô; DET → CD | s02, s04, s06–s08, s12, s15, s17–s18, s20 |
| H4 | S có ADVP_TIME và dấu phẩy; PP gắn VP hoặc S | s09–s12, s16, s19 |
| H5 | VP có NEG đứng trước V | s13–s15, s20 |

## 5. Mơ hồ và đệ quy trái

Mơ hồ thực sự: PP chỉ nơi chốn có thể là con cuối VP hoặc con cuối S. Các luật S có PP kết hợp với VP không PP, hoặc S không PP kết hợp với VP có PP.

Ví dụ s11 (hai cây được chép từ corpus_seed.pl):
```prolog
s(np(pn('hoa')), vp(advp(adv('đang')), v('học'), pp(p('ở'), np(n('nhà')))))
s(np(pn('hoa')), vp(advp(adv('đang')), v('học')), pp(p('ở'), np(n('nhà'))))
```
Các câu s09–s12 đều có hai cây chuẩn. Phải giữ cả hai; không tính cây lặp là mơ hồ đúng.

Ba luật đệ quy trái trực tiếp: NP → NP ADJP; NP → NP DEM; NP → NP ADJP DEM. Chúng biểu diễn NP chứa UN N được bọc bởi NP ngoài, nhưng trong CFG thuần còn cho phép gắn phụ ngữ vào NP tùy ý và lặp. Không chuyển nguyên xi sang DCG chạy từ trái sang phải. Khi viết lại ở giai đoạn 3, đọc UN và N trước, đọc ADJP/DEM sau, dựng NP trong từ UN N rồi bọc NP ngoài đúng dạng cây; không được làm mất nút NP trong. Các luật NP → DET NP, NP → N NP và VP chứa VP có tiêu thụ token trước khi gọi đệ quy, không phải đệ quy trái trực tiếp. Vẫn phải hạn chế chúng theo quy ước để không sinh cây sai.

## 6. Ràng buộc cần hiện thực bằng tham số phụ ở DCG

CFG ban đầu là lớp cấu trúc, không phải bộ nhận dạng chính xác mọi chuỗi. Dùng thông tin cú pháp và phép hợp nhất trong bước 3, giữ nhãn cây như nguồn:

| Ràng buộc | Yêu cầu |
| --- | --- |
| Khung động từ | VP không bổ ngữ dùng intransitive; VP có NP dùng transitive; VP có VP dùng vp_complement_verb. Động từ học có hai lớp, thích có hai lớp, phải chọn theo khung, không sinh trùng. |
| Bổ ngữ VP | VP con của thích chỉ có V hoặc V NP theo conventions; không ADVP, NEG hay PP bên trong bổ ngữ. |
| Phó từ | Phó từ thời/thể dùng trước động từ; rất là phó từ mức độ dùng trước thích hoặc trong ADJP. |
| Cặp UN–N | Chỉ nhận cặp có unit_for/2; kiểm tra đúng token danh từ trung tâm. |
| Danh từ xưng hô | N ở vị trí đầu NP → N NP là title_noun; NP sau là cụm danh từ chỉ người. |
| Cụm NP lồng | NP trong ba luật đệ quy trái là lõi UN N; không lồng phụ ngữ nhiều lần hoặc gắn vào PN trái quy ước. DET/CD và danh từ xưng hô phải bọc đúng NP theo conventions. |
| PP nơi chốn | PP là cụm chỉ nơi chốn; dùng danh từ nơi chốn phù hợp, chỉ gắn một PP cuối vào VP chính hoặc S trong phạm vi đề. |
| Cây chuẩn | Không thêm nút đặc trưng, nút rỗng hoặc nhãn phụ vào term cây. |

Ví dụ đối chứng đã nêu trong requirements:
- Hoa nghỉ sách / Hoa trả sách: CFG cấu trúc VP → V NP cho phép cả hai; DCG phân biệt khung nội/ngoại động từ.
- Nam mượn tờ sách / Nam mượn tờ báo: CFG cấu trúc NP → UN N cho phép cả hai; DCG đối chiếu unit_for/2.

Không tự thêm từ vựng. Những giới hạn lựa chọn chi tiết chưa được kiểm chứng bằng parser ở giai đoạn này; phải đối chiếu quy ước và các tập kiểm thử khi hiện thực DCG.

## 7. Kiểm tra giai đoạn 2

- Đối chiếu trực tiếp các nút và vế phải của 20 cây chính cùng 4 cây thay thế.
- Kiểm tra các lá thuộc lớp từ vựng tương ứng.
- Kiểm tra cấu trúc CFG, không đồng nhất kết quả này với việc DCG đã phân tích chính xác 24 cây.
- Cần đọc, hiểu và tự giải thích các luật trước khi viết báo cáo.

Nguồn: requirements.pdf mục 2; conventions.pdf mục 1, 2, 4; corpus_seed.pl; lexicon.pl. Các nhóm luật và phương án tổ chức CFG do trợ lý AI đề xuất theo yêu cầu làm việc của sinh viên, chưa phải bài nộp cuối cùng.
