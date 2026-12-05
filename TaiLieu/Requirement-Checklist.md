# ĐỐI CHIẾU YÊU CẦU ĐỒ ÁN — BỘ PHÂN TÍCH CÚ PHÁP DCG CHO TIẾNG VIỆT

- Học phần: Ngôn ngữ học máy tính; HK1 / 2026–2027.
- Ngày kiểm tra: 05/12/2026.
- Môi trường thực tế: SWI-Prolog 11.0.1 (x64-win64).
- Phiên bản mã nguồn nghiệm thu: commit `79cf1b110561b88f78fa3d9626470b91f0d6db3e`.
- Căn cứ: [requirements.txt](requirements.txt), [conventions.txt](conventions.txt), [report_template.txt](report_template.txt).
- Phạm vi: nghiệm thu kỹ thuật và dữ liệu, không thay thế report.pdf hoặc xác nhận điểm chính thức của giảng viên.

## 1. Kết luận nghiệm thu

**Phần lập trình và dữ liệu đạt 47/47 ca kiểm thử chính thức, 55/55 cây kỳ vọng khớp, không thiếu và không thừa cây.** Chương trình nạp được trong SWI-Prolog mà không có lỗi/cảnh báo từ văn phạm. Hai tệp dữ liệu gốc giữ nguyên SHA256. Chưa có report.pdf và ZIP nộp bài; chưa có kết quả tập kiểm tra ẩn của giảng viên. Do đó chưa kết luận hoàn thành mọi yêu cầu nộp bài.

## 2. Ma trận đối chiếu theo requirements.pdf

| Mục đề | Yêu cầu | Minh chứng | Trạng thái |
|---|---|---|---|
| 1.1 | CFG, DCG, tham số phụ, dữ liệu và đối chiếu | CFG-Design.md; grammar.pl; derived.pl; tests.pl; mục 5–7 file này | Đạt kỹ thuật |
| 1.2 | 20 câu gốc; 60 mục từ; giữ nguyên hai tệp | 20 seed/4, 4 seed_alternative/2; 60 atom khác nhau, 62 entry/2 do học và thích có hai lớp; SHA256 mục 8 | Đạt |
| 1.3 | Token atom chữ thường, mục nhiều tiếng có dấu cách, cây term, dấu phẩy riêng | Hai tệp gốc; các dữ liệu mới; kết quả đối chiếu chuỗi lá | Đạt trên dữ liệu |
| 1.4 | Hoàn tất thiết kế, dữ liệu, kiểm tra, báo cáo và giải nén thử | Mã nguồn và dữ liệu đã kiểm tra; báo cáo/ZIP chưa có | Một phần |
| 2.1 | CFG khởi đầu S, bao phủ H1–H5, dạng cây, ví dụ từng luật, lớp từ vựng, mơ hồ và đệ quy trái | CFG-Design.md: 44 luật cấu trúc, 12 nhóm ánh xạ từ vựng; 24/24 cây gốc được bao phủ cấu trúc | Đạt ở bản thiết kế |
| 2.2 | CFG chuyển thành DCG, tham số cây, tra entry/2, xử lý đệ quy trái | grammar.pl; các nhóm s, np, vp, pp, advp, adjp, det và luật từ vựng; kiểm tra 47 ca | Đạt kỹ thuật; bảng ánh xạ từng luật trong báo cáo còn thiếu |
| 2.3 | Ít nhất một tham số cú pháp dùng hợp nhất để bác bỏ câu sai | v(Tree, Frame), np(Tree, Class); unit_for/2; ví dụ mục 4 | Đạt |
| 2.4 | s//1; ensure_loaded(lexicon); không lỗi/cảnh báo, không thêm từ, không đọc corpus, luật tổng quát, truy vấn dừng, từ lạ bị bác bỏ | grammar.pl; nạp độc lập; tất cả ca thử kết thúc; phép thử từ lạ; không tra corpus trong parser | Đạt trên phạm vi kiểm tra |
| 2.5 | Giữ đủ cây chính và cây thay thế | s09–s12 mỗi câu trả về hai cây; 24/24 cây gốc | Đạt |
| 3.1–3.2 | Một phép biến đổi trên câu hạt giống, đủ sáu loại và đúng điều kiện | derived.pl, bảng mục 6, kiểm tra từng câu gốc và cây | Đạt |
| 3.3 | Ít nhất 3 câu/loại từ 3 gốc khác nhau; ít nhất 18; cây đủ và đúng chuỗi lá; không tính ví dụ s16_neg và s03_loc | 18 bản ghi, 22 cây; 3 gốc khác nhau mỗi loại; không có hai ID ví dụ; kiểm tra chuỗi lá thành công | Đạt về cấu trúc và dữ liệu |
| 3.4–3.5 | derived/5, ID, parent, transform, Tokens, GoldTrees dạng danh sách | derived.pl | Đạt |
| 4.1 | test_case/3; 3 câu mơ hồ, 3 cặp sai–đúng tối thiểu; không tính t01–t03 | tests.pl: t04–t12; 9 ca; 3 câu sai có [] | Đạt |
| 4.2 | Nạp grammar, findall/3 + phrase/2 + length/2; kiểm cây chuẩn | Truy vấn mục 9; SWI-Prolog 11.0.1 | Đạt |
| 4.3 | Đối chiếu từng câu: kỳ vọng, trả về, khớp, thiếu, thừa, đạt | Bảng 47 ca ở phụ lục A | Đạt kiểm tra tự động; cần tự đối chiếu thủ công theo đề |
| 4.4 | Tổng hợp ba tập, H1–H5 và phép biến đổi; phân tích câu chưa đạt | Mục 5–7 | Có dữ liệu để lập báo cáo |
| 4.5 | 10 câu thăm dò và 9 chuỗi bác bỏ do giảng viên giữ riêng | Tập thử mở rộng nội bộ từng đạt 19/19, không phải tập của giảng viên | Chưa xác nhận tập ẩn |
| 5 | ZIP đúng tên MSSV, 6 tệp cùng thư mục | 5 tệp .pl hiện diện; report.pdf và ZIP chưa tạo | Chưa đủ |
| 6 | Đánh giá theo thang điểm 10 | Mục 10 | Chưa chấm điểm |
| Trang 11 | Liêm chính học thuật và trích dẫn nguồn | Kiểm tra quy định với giảng viên và thực hiện khi nộp | Không xác nhận bằng kiểm thử kỹ thuật |

## 3. Văn phạm H1–H5

| Hiện tượng | Minh chứng trong grammar.pl | Ca minh họa |
|---|---|---|
| H1 — Nội động từ | vp(vp(V), bare) với v(V, intransitive); các biến thể phó từ, phủ định, PP | s01, s11, s16 |
| H2 — Bổ ngữ NP hoặc VP | v(V, transitive) + np; v(V, vp_complement_verb) + vp_complement | s03, s06, s09 |
| H3 — Cụm danh từ mở rộng | np, np_nominal, np_common, np_unit, det, adjp, dem; title_noun | s02, s04, s06, s07, s08, s17 |
| H4 — Thời gian, PP | s có advp_time và ','; PP là con cuối VP hoặc S | s09–s12, s16, s19 |
| H5 — Phủ định | neg(NEG) ngay trước v(V) | s13–s15, s20 |

Đệ quy trái của CFG: NP → NP ADJP, NP → NP DEM, NP → NP ADJP DEM. Trong DCG, np_unit đọc unit_pair trước rồi mới đọc ADJP/DEM và dựng cây NP lồng. Mơ hồ thực: PP cuối câu có hai vị trí gắn. Các tham số bare/loc kiểm soát không lặp hai PP trong phạm vi thiết kế.

## 4. Minh chứng tham số phụ và ràng buộc

- `v(v(W), Frame) --> [W], { entry(W, Frame) }.` Frame nhận lớp động từ phù hợp với khung bổ ngữ. Ví dụ t09 bị bác bỏ do nội động từ có tân ngữ; t10 được nhận.
- `np(Tree, Class)` truyền lớp danh từ trung tâm. PP chỉ nơi chốn dùng `np(NP, place_noun)`.
- `unit_pair(un(U), n(N))` kiểm tra `unit_for(U, N)`: t07 (quyển báo) bị bác bỏ; t08 (tờ báo) được nhận.
- t11 thiếu dấu phẩy sau trạng ngữ thời gian bị bác bỏ, t12 có dấu phẩy được nhận.
- Cây trả về không chứa Frame, Class, bare/loc hay nút none.

## 5. Kết quả nghiệm thu chính thức (chạy lại ngày 05/12/2026)

| Tập | Số câu | Đạt | Kỳ vọng | Trả về | Khớp | Thiếu | Thừa |
|---|---:|---:|---:|---:|---:|---:|---:|
| Hạt giống | 20 | 20 | 24 | 24 | 24 | 0 | 0 |
| Phái sinh | 18 | 18 | 22 | 22 | 22 | 0 | 0 |
| Kiểm thử | 9 | 9 | 9 | 9 | 9 | 0 | 0 |
| Tổng | 47 | 47 | 55 | 55 | 55 | 0 | 0 |

- Kỳ vọng: số cây chuẩn.
- Trả về: số cây từ findall/3.
- Khớp: số cây chuẩn xuất hiện trong danh sách trả về.
- Thiếu = Kỳ vọng − Khớp.
- Thừa = Trả về − Khớp (bao gồm cây lặp).
- Đạt khi Thiếu = 0 và Thừa = 0.

### Theo hiện tượng trên tập hạt giống

| Hiện tượng | Mã câu | Số câu | Đạt |
|---|---|---:|---:|
| H1 | s01, s11, s16 | 3 | 3 |
| H2 | s02–s10, s12–s15, s17–s20 | 17 | 17 |
| H3 | s02, s04, s06–s08, s12, s15, s17, s18, s20 | 10 | 10 |
| H4 | s09–s12, s16, s19 | 6 | 6 |
| H5 | s13–s15, s20 | 4 | 4 |

Một câu có thể mang nhiều nhãn; không cộng thành số câu duy nhất.

## 6. Đối chiếu sáu phép biến đổi

| Phép | ID câu phái sinh | Mã câu gốc | Kỳ vọng cây | Số câu đạt |
|---|---|---|---:|---:|
| subst | s01_subst, s04_subst, s09_subst | s01, s04, s09 | 4 | 3/3 |
| neg | s04_neg, s17_neg, s19_neg | s04, s17, s19 | 3 | 3/3 |
| time | s01_time, s05_time, s13_time | s01, s05, s13 | 3 | 3/3 |
| loc | s02_loc, s05_loc, s18_loc | s02, s05, s18 | 6 | 3/3 |
| dem | s05_dem, s17_dem, s20_dem | s05, s17, s20 | 3 | 3/3 |
| adjp | s02_adjp, s13_adjp, s20_adjp | s02, s13, s20 | 3 | 3/3 |
| Tổng | 18 bản ghi | 3 gốc khác nhau mỗi phép | 22 | 18/18 |

- subst: Lan → Hoa (proper_name); cuốn → quyển (unit_noun, sách tương thích); Nam → An (proper_name, giữ hai cây s09).
- neg: thêm không/chưa vào VP chính bắt đầu bằng V.
- time: thêm trạng ngữ và dấu phẩy ở đầu S.
- loc: thêm PP vào câu chưa có PP, viết cả cây gắn VP lẫn S.
- dem: thêm này/đó vào NP tân ngữ chưa có chỉ định từ, giữ cấu trúc NP lồng khi có UN.
- adjp: thêm khó/hay/cũ vào NP tân ngữ chưa có tính từ.
- Đối chiếu chuỗi lá và số gốc khác nhau: không phát hiện lỗi ở lần kiểm tra giai đoạn 4.

## 7. Phân tích lỗi và giới hạn

Không phát hiện ca chưa đạt trong 47 ca chính thức. Cụm PP mơ hồ trả về đủ hai cây khác nhau; không có cây lặp trên bộ đã chạy. Lần nghiệm thu trước còn có 19 ca thăm dò nội bộ (10 câu đúng và 9 câu sai) đạt 19/19. Không lấy kết quả này làm điểm tập ẩn của giảng viên.

Phạm vi chỉ là H1–H5 và từ vựng được cấp; không tuyên bố xử lý toàn bộ ngữ pháp tiếng Việt. Cần rà soát bảng đối chiếu CFG–DCG từng luật khi viết báo cáo, xác nhận yêu cầu học thuật và kiểm tra thủ công theo hướng dẫn của đề.

## 8. Kiểm tra tệp gốc và Git

| Tệp | Byte | SHA256 |
|---|---:|---|
| lexicon.pl | 2143 | FC7C75E928090526291413F84E0FA6E2E6AEAA253794376A0E64160984F9F21D |
| corpus_seed.pl | 4985 | 3EA7ACBB95AF8DC95A5A68EE7D052FD5C98B38CEC1BFDAF4DB516CBE736C3B3A |

Khớp các giá trị kiểm tra khi chuẩn bị dự án. Git trước khi tạo tài liệu này: main đồng bộ origin/main, không có thay đổi chưa commit. Repo: https://github.com/DZT711/SWI-Prolog (private).

## 9. Tái hiện kiểm thử

Mở SWI-Prolog trong thư mục dự án. Không nhập lại dấu nhắc ?-.

```prolog
[grammar].
[corpus_seed, derived, tests].
```

Kiểm một câu theo mục 4.2:

```prolog
findall(T, phrase(s(T), ['lan', 'đang', 'mỉm cười']), Ts), length(Ts, N).
```

Đối chiếu tập hạt giống (giữ cả cây trùng để phát hiện mơ hồ giả):

```prolog
forall(seed(Id, _, Tokens, G),
    (findall(A, seed_alternative(Id, A), Alt),
     findall(T, phrase(s(T), Tokens), Actual),
     msort([G|Alt], Expected), msort(Actual, Sorted),
     (Expected == Sorted -> Status = pass ; Status = fail),
     format('~w: ~w~n', [Id, Status]))).
```

Đối chiếu dữ liệu phái sinh:

```prolog
forall(derived(Id, _, _, Tokens, Gold),
    (findall(T, phrase(s(T), Tokens), Actual),
     msort(Gold, E), msort(Actual, A),
     (E == A -> Status = pass ; Status = fail),
     format('~w: ~w~n', [Id, Status]))).
```

Đối chiếu bộ kiểm thử:

```prolog
forall(test_case(Id, Tokens, Gold),
    (findall(T, phrase(s(T), Tokens), Actual),
     msort(Gold, E), msort(Actual, A),
     (E == A -> Status = pass ; Status = fail),
     format('~w: ~w~n', [Id, Status]))).
```

Các truy vấn trên chỉ hỗ trợ nghiệm thu; không phải chương trình phụ trợ trong sản phẩm nộp. Theo đề, cần đối chiếu thủ công khi lập báo cáo.

## 10. Đối chiếu rubric (không tự chấm điểm)

| Tiêu chí | Điểm tối đa theo đề | Hiện trạng |
|---|---:|---|
| CFG | 2,0 | Có thiết kế; cần trình bày trong báo cáo |
| DCG | 2,5 | 47/47 ca chính thức đạt; tập ẩn chưa biết |
| Tham số phụ | 1,0 | Có minh chứng trong grammar.pl và cặp đối chứng |
| Dữ liệu phái sinh | 1,5 | Đủ 18 ca, 6 phép |
| Bộ kiểm thử | 1,0 | Đủ 9 ca và đúng cơ cấu |
| Đối chiếu và phân tích lỗi | 1,0 | Có kết quả nghiệm thu; báo cáo chưa viết |
| Đầy đủ và hình thức bài nộp | 1,0 | Chưa đủ report.pdf và ZIP |
| Tổng tối đa | 10,0 | Điểm thực tế do giảng viên quyết định |

## 11. Checklist đóng gói

- [x] grammar.pl
- [x] lexicon.pl
- [x] corpus_seed.pl
- [x] derived.pl
- [x] tests.pl
- [ ] report.pdf theo report_template.txt, gồm bảng từng luật CFG–DCG và đóng góp thành viên.
- [ ] Đối chiếu thủ công và trích dẫn nguồn theo yêu cầu.
- [ ] ZIP tên MSSV_DCG.zip hoặc MSSV1_MSSV2_DCG.zip, đúng 6 tệp cùng thư mục.
- [ ] Giải nén thử và chạy lại.

## Phụ lục A — Kết quả từng câu (47 ca)

| Tập | ID | Câu | Kỳ vọng | Trả về | Khớp | Thiếu | Thừa | Đạt? |
|---|---|---|---:|---:|---:|---:|---:|---|
| Hạt giống | s01 | Lan đang mỉm cười | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s02 | Các sinh viên đang làm bài | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s03 | Lan đang đọc sách | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s04 | Minh mượn hai cuốn sách mới | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s05 | Hoa đã trả sách | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s06 | Anh sinh viên đó rất thích đọc sách | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s07 | Nam đang đọc một cuốn sách rất hay | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s08 | Anh ấy đang tìm một cuốn tạp chí cũ | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s09 | Sáng nay, Nam học bài ở thư viện | 2 | 2 | 2 | 0 | 0 | Đạt |
| Hạt giống | s10 | Hôm qua, Minh mượn sách ở thư viện | 2 | 2 | 2 | 0 | 0 | Đạt |
| Hạt giống | s11 | Hoa đang học ở nhà | 2 | 2 | 2 | 0 | 0 | Đạt |
| Hạt giống | s12 | Các sinh viên đang đọc sách trong thư viện | 2 | 2 | 2 | 0 | 0 | Đạt |
| Hạt giống | s13 | Lan không đọc sách | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s14 | Minh chưa trả sách | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s15 | Sinh viên này không nộp bài | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s16 | Hôm nay, Nam nghỉ | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s17 | Sinh viên này mượn một cuốn sách | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s18 | An tìm ba quyển sách cũ | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s19 | Tuần trước, Minh trả tạp chí | 1 | 1 | 1 | 0 | 0 | Đạt |
| Hạt giống | s20 | Nam không mượn tờ báo | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s01_subst | Hoa đang mỉm cười | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s04_subst | Minh mượn hai quyển sách mới | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s09_subst | Sáng nay, An học bài ở thư viện | 2 | 2 | 2 | 0 | 0 | Đạt |
| Phái sinh | s04_neg | Minh không mượn hai cuốn sách mới | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s17_neg | Sinh viên này chưa mượn một cuốn sách | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s19_neg | Tuần trước, Minh không trả tạp chí | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s01_time | Sáng nay, Lan đang mỉm cười | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s05_time | Hôm qua, Hoa đã trả sách | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s13_time | Hôm nay, Lan không đọc sách | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s02_loc | Các sinh viên đang làm bài trong lớp | 2 | 2 | 2 | 0 | 0 | Đạt |
| Phái sinh | s05_loc | Hoa đã trả sách ở thư viện | 2 | 2 | 2 | 0 | 0 | Đạt |
| Phái sinh | s18_loc | An tìm ba quyển sách cũ tại thư viện | 2 | 2 | 2 | 0 | 0 | Đạt |
| Phái sinh | s05_dem | Hoa đã trả sách đó | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s17_dem | Sinh viên này mượn một cuốn sách đó | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s20_dem | Nam không mượn tờ báo này | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s02_adjp | Các sinh viên đang làm bài khó | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s13_adjp | Lan không đọc sách hay | 1 | 1 | 1 | 0 | 0 | Đạt |
| Phái sinh | s20_adjp | Nam không mượn tờ báo cũ | 1 | 1 | 1 | 0 | 0 | Đạt |
| Kiểm thử | t04 | An đang làm việc ở nhà | 2 | 2 | 2 | 0 | 0 | Đạt |
| Kiểm thử | t05 | Tối qua, Hoa đọc tạp chí trong thư viện | 2 | 2 | 2 | 0 | 0 | Đạt |
| Kiểm thử | t06 | Minh chưa tìm cuốn sách mới ở lớp | 2 | 2 | 2 | 0 | 0 | Đạt |
| Kiểm thử | t07 | An mượn quyển báo | 0 | 0 | 0 | 0 | 0 | Đạt |
| Kiểm thử | t08 | An mượn tờ báo | 1 | 1 | 1 | 0 | 0 | Đạt |
| Kiểm thử | t09 | Minh mỉm cười tạp chí | 0 | 0 | 0 | 0 | 0 | Đạt |
| Kiểm thử | t10 | Minh xem tạp chí | 1 | 1 | 1 | 0 | 0 | Đạt |
| Kiểm thử | t11 | Tuần trước Lan nghỉ (thiếu dấu phẩy) | 0 | 0 | 0 | 0 | 0 | Đạt |
| Kiểm thử | t12 | Tuần trước, Lan nghỉ | 1 | 1 | 1 | 0 | 0 | Đạt |

Kết quả SWI-Prolog: TOTAL=47 BAD=[] ENTRY_FACTS=62 UNIQUE_TOKENS=60.
