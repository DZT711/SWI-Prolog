# Bộ phân tích cú pháp DCG cho tiếng Việt

[![Language: Prolog](https://img.shields.io/badge/Language-Prolog-E61B23?style=for-the-badge)](https://www.swi-prolog.org/) [![SWI-Prolog 11.0.1](https://img.shields.io/badge/SWI--Prolog-11.0.1-336699?style=for-the-badge)](https://www.swi-prolog.org/) ![CFG](https://img.shields.io/badge/Grammar-CFG-7952B3?style=for-the-badge) ![DCG](https://img.shields.io/badge/Parser-DCG-00897B?style=for-the-badge)

[![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)](https://git-scm.com/) [![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/DZT711/SWI-Prolog) ![Windows x64](https://img.shields.io/badge/Platform-Windows%20x64-0078D4?style=for-the-badge) [![Markdown](https://img.shields.io/badge/Docs-Markdown-333333?style=for-the-badge&logo=markdown&logoColor=white)](https://github.com/DZT711/SWI-Prolog/blob/main/README.md)

Đồ án học phần **Ngôn ngữ học máy tính** — HK1 / 2026–2027. Văn phạm CFG được chuyển thành DCG trên SWI-Prolog, nhận danh sách token và trả về cây cú pháp dạng term Prolog. Phạm vi giới hạn trong H1–H5 và từ vựng được cung cấp.

## 1. Môi trường và cấu trúc

- SWI-Prolog (đã nghiệm thu với phiên bản 11.0.1, Windows x64).
- Git để tải repository; tài khoản phải có quyền truy cập vì repository là private.
- Không cần cài thư viện bổ sung hoặc biên dịch.

| Tệp | Vai trò |
| --- | --- |
| [grammar.pl](grammar.pl) | Văn phạm DCG, điểm vào s//1 |
| [lexicon.pl](lexicon.pl) | Từ vựng cố định: 60 token khác nhau, 62 fact entry/2 |
| [corpus_seed.pl](corpus_seed.pl) | 20 câu gốc, 24 cây chuẩn |
| [derived.pl](derived.pl) | 18 câu phái sinh, 22 cây chuẩn |
| [tests.pl](tests.pl) | 9 ca kiểm thử, 9 cây kỳ vọng |
| [TaiLieu/requirements.txt](TaiLieu/requirements.txt) | Yêu cầu và tiêu chí chấm điểm |
| [TaiLieu/conventions.txt](TaiLieu/conventions.txt) | Quy ước token và cây |
| [TaiLieu/CFG-Design.md](TaiLieu/CFG-Design.md) | Thiết kế CFG |
| [TaiLieu/Requirement-Checklist.md](TaiLieu/Requirement-Checklist.md) | Đối chiếu yêu cầu và bảng kết quả từng câu |
| [TaiLieu/report_template.txt](TaiLieu/report_template.txt) | Mẫu báo cáo |

## 2. Cách chạy

### 2.1. Dùng terminal

Cài SWI-Prolog từ https://www.swi-prolog.org/Download.html và kiểm tra:

~~~powershell
swipl --version
~~~

Nếu chưa có dự án trên máy:

~~~powershell
git clone https://github.com/DZT711/SWI-Prolog.git
cd SWI-Prolog
swipl
~~~

Nếu đã có thư mục dự án trên Windows:

~~~powershell
cd F:\Project\DCG-TiengViet
swipl
~~~

### 2.2. Dùng SWI-Prolog GUI Console trên Windows

Mở SWI-Prolog (swipl-win.exe), rồi nhập lệnh sau để chuyển đến thư mục dự án (đổi đường dẫn nếu cần):

~~~prolog
working_directory(_, 'F:/Project/DCG-TiengViet/').
~~~

Trong cả hai cách, nạp văn phạm:

~~~prolog
[grammar].
~~~

Kết quả mong đợi: true. Không có lỗi hoặc cảnh báo từ văn phạm.

Nạp thêm dữ liệu để kiểm thử:

~~~prolog
[corpus_seed, derived, tests].
~~~

**Lưu ý:** Chỉ sao chép nội dung truy vấn, không nhập dấu nhắc ?-. Mỗi truy vấn kết thúc bằng dấu chấm và Enter. Dấu | là dấu nhắc tiếp dòng khi truy vấn chưa hoàn chỉnh. Nếu Prolog dừng ở một nghiệm và chờ lựa chọn, nhấn ; để tìm nghiệm tiếp theo hoặc Enter để kết thúc. Để nạp lại các file đã sửa, dùng make. Để thoát, dùng halt.

## 3. Quy ước đầu vào và đầu ra

- Token là atom chữ thường, UTF-8, Unicode NFC.
- Từ nhiều tiếng là một atom chứa dấu cách, ví dụ 'sinh viên', 'mỉm cười'.
- Không thêm dấu câu cuối câu; dấu phẩy sau trạng ngữ thời gian đầu câu là token ',' riêng.
- Chỉ dùng từ vựng cố định. Chương trình không tự tách một chuỗi văn bản thành token.
- Cây là term với nhãn s, np, vp, pp, advp, advp_time, adjp, det, dem, pn, n, un, v, adv, neg, adj, cd, p. Không có nút none hoặc tham số đặc trưng trong cây.

Phân tích một câu:

~~~prolog
phrase(s(T), ['lan', 'đang', 'mỉm cười']).
~~~

Lấy tất cả cây và số lượng, đúng Mục 4.2 của đề:

~~~prolog
findall(T, phrase(s(T), ['lan', 'đang', 'mỉm cười']), Ts), length(Ts, N).
~~~

Kết quả:

~~~prolog
Ts = [s(np(pn(lan)), vp(advp(adv(đang)), v('mỉm cười')))],
N = 1.
~~~

Kiểm tra một cây chuẩn cụ thể:

~~~prolog
phrase(s(s(np(pn('lan')), vp(advp(adv('đang')), v('mỉm cười')))),
       ['lan', 'đang', 'mỉm cười']).
~~~

Mong đợi: true. Dấu nháy quanh atom đơn giản có thể không xuất hiện khi Prolog in kết quả, không làm thay đổi cây.

## 4. Kiểm thử theo H1–H5 và ràng buộc cú pháp

Các truy vấn dưới đây chạy riêng từng dòng. Dùng findall để không bỏ sót nghiệm.

### H1 — Nội động từ

~~~prolog
findall(T, phrase(s(T), ['nam', 'nghỉ']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['lan', 'đang', 'mỉm cười']), Ts), length(Ts, N).
~~~

Mỗi câu có N = 1.

### H2 — Ngoại động từ và bổ ngữ VP

~~~prolog
findall(T, phrase(s(T), ['lan', 'đọc', 'sách']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['nam', 'thích', 'đọc', 'sách']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['lan', 'thích', 'mỉm cười']), Ts), length(Ts, N).
~~~

Mỗi câu có N = 1. VP bổ ngữ của thích có dạng vp(V) hoặc vp(V, NP), không chứa phó từ theo quy ước.

### H3 — Cụm danh từ mở rộng

~~~prolog
findall(T, phrase(s(T), ['các', 'sinh viên', 'đang', 'làm', 'bài']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['minh', 'mượn', 'hai', 'cuốn', 'sách', 'mới']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['nam', 'đang', 'đọc', 'một', 'cuốn', 'sách', 'rất', 'hay']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['anh', 'sinh viên', 'đó', 'rất', 'thích', 'đọc', 'sách']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['anh ấy', 'đang', 'tìm', 'một', 'cuốn', 'tạp chí', 'cũ']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['minh', 'mượn', 'cuốn', 'sách', 'mới', 'này']), Ts), length(Ts, N).
~~~

Mỗi câu có N = 1. Kiểm tra đúng thứ tự tính từ trước chỉ định từ, số từ trong det(cd(C)), cụm UN–N có phụ ngữ được bọc trong NP ngoài.

### H4 — Trạng ngữ thời gian và mơ hồ PP

~~~prolog
findall(T, phrase(s(T), ['hôm nay', ',', 'nam', 'nghỉ']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['hoa', 'đang', 'học', 'ở', 'nhà']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['sáng nay', ',', 'nam', 'học', 'bài', 'ở', 'thư viện']), Ts), length(Ts, N).
~~~

Số cây tương ứng: 1, 2, 2. Ví dụ câu thứ hai có hai cây:

~~~prolog
s(np(pn(hoa)), vp(advp(adv(đang)), v(học), pp(p(ở), np(n(nhà)))))
s(np(pn(hoa)), vp(advp(adv(đang)), v(học)), pp(p(ở), np(n(nhà))))
~~~

PP gắn vào VP hoặc vào S. Hai cây khác cấu trúc, không phải bản sao.

### H5 — Phủ định

~~~prolog
findall(T, phrase(s(T), ['lan', 'không', 'đọc', 'sách']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['minh', 'chưa', 'trả', 'sách']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['nam', 'không', 'nghỉ']), Ts), length(Ts, N).
~~~

Mỗi câu có N = 1, nút neg đứng ngay trước v.

### Tham số phụ, unification và chuỗi sai — Mục 2.3–2.4

~~~prolog
findall(T, phrase(s(T), ['hoa', 'nghỉ', 'sách']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['hoa', 'trả', 'sách']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['nam', 'mượn', 'tờ', 'sách']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['nam', 'mượn', 'tờ', 'báo']), Ts), length(Ts, N).
~~~

Mong đợi lần lượt N = 0, 1, 0, 1. Tham số Frame trong v(Tree, Frame) thống nhất với khung bổ ngữ. Cặp UN–N được kiểm tra bằng unit_for/2; Class trong np(Tree, Class) còn kiểm soát lớp danh từ trung tâm.

Các chuỗi sau đều phải trả Ts = [] và N = 0:

~~~prolog
findall(T, phrase(s(T), ['minh', 'mượn']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['hôm nay', 'nam', 'nghỉ']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['lan', 'đọc', 'không', 'sách']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['nam', 'mượn', 'sách', 'cuốn']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['lan', 'thích', 'đang', 'đọc', 'sách']), Ts), length(Ts, N).
findall(T, phrase(s(T), ['lan', 'đọc', 'xyz']), Ts), length(Ts, N).
findall(T, phrase(s(T), []), Ts), length(Ts, N).
~~~

## 5. Kiểm tra dữ liệu theo Mục 3 và 4.1

### 5.1. Tập hạt giống và từ vựng

~~~prolog
findall(Id, seed(Id, _, _, _), Ids), length(Ids, N).
findall(T, (seed(_, _, _, T); seed_alternative(_, T)), Ts), length(Ts, N).
findall(W, entry(W, _), Ws), length(Ws, Facts), sort(Ws, Unique), length(Unique, Words).
~~~

Mong đợi: 20 câu, 24 cây, Facts = 62, Words = 60. Hai mục từ học và thích có nhiều lớp sử dụng.

### 5.2. Sáu phép biến đổi trong derived.pl

| Phép | Mã câu phái sinh | Điều kiện chính | Số cây |
| --- | --- | --- | ---: |
| subst | s01_subst, s04_subst, s09_subst | Thay đúng một lá cùng lớp, giữ tương thích | 4 |
| neg | s04_neg, s17_neg, s19_neg | VP bắt đầu bằng V, chưa có phủ định | 3 |
| time | s01_time, s05_time, s13_time | Chưa có thời gian đầu câu, thêm dấu phẩy | 3 |
| loc | s02_loc, s05_loc, s18_loc | Chưa có PP, thêm hai cây gắn PP | 6 |
| dem | s05_dem, s17_dem, s20_dem | NP tân ngữ không phải PN, chưa có DEM | 3 |
| adjp | s02_adjp, s13_adjp, s20_adjp | NP tân ngữ không phải PN, chưa có ADJP | 3 |

Kiểm tra số bản ghi và số câu gốc khác nhau:

~~~prolog
findall(Id, derived(Id, _, _, _, _), Ids), length(Ids, N).
forall(member(K, [subst, neg, time, loc, dem, adjp]),
    (findall(P, derived(_, P, K, _, _), Ps),
     sort(Ps, Unique), length(Ps, N), length(Unique, U),
     format('~w: records=~w, parents=~w~n', [K, N, U]))).
~~~

Mong đợi: 18 bản ghi, mỗi loại records=3, parents=3.

Kiểm tra mã gốc, hai ID mẫu không tính, ID không trùng, cây chuẩn không trùng, chuỗi lá đúng token và từ vựng:

~~~prolog
forall(derived(_, P, _, _, _), seed(P, _, _, _)).
\+ derived(s16_neg, _, _, _, _), \+ derived(s03_loc, _, _, _, _).
findall(Id, derived(Id, _, _, _, _), Ids), sort(Ids, Unique), length(Ids, N), length(Unique, N).
forall(derived(_, _, _, Tokens, Gold),
    (Gold = [_|_], sort(Gold, Unique), length(Gold, N), length(Unique, N),
     forall(member(Tree, Gold),
         (findall(A, (sub_term(A, Tree), atom(A)), Leaves), Leaves == Tokens)),
     forall(member(W, Tokens), (W == ',' ; once(entry(W, _)))))).
~~~

Mỗi truy vấn kiểm tra phải thành công (ID: N = 18). Ngoài các kiểm tra hình thức này, cần đọc cây cha và cây phái sinh để xác nhận đúng một phép biến đổi và đúng ngữ pháp; số lượng đúng không tự chứng minh điều đó.

### 5.3. Bộ tests.pl

| Ca | Nội dung | Kỳ vọng |
| --- | --- | ---: |
| t04 | An đang làm việc ở nhà | 2 |
| t05 | Tối qua, Hoa đọc tạp chí trong thư viện | 2 |
| t06 | Minh chưa tìm cuốn sách mới ở lớp | 2 |
| t07 | An mượn quyển báo (sai cặp đơn vị) | 0 |
| t08 | An mượn tờ báo | 1 |
| t09 | Minh mỉm cười tạp chí (sai khung V) | 0 |
| t10 | Minh xem tạp chí | 1 |
| t11 | Tuần trước Lan nghỉ (thiếu dấu phẩy) | 0 |
| t12 | Tuần trước, Lan nghỉ | 1 |

Kiểm tra cơ cấu:

~~~prolog
findall(I, test_case(I, _, _), Ids), length(Ids, N).
findall(I, (test_case(I, _, G), length(G, N), N >= 2), Amb), length(Amb, Count).
findall(I, test_case(I, _, []), Reject), length(Reject, Count).
~~~

Mong đợi: N = 9, Count = 3 ở hai truy vấn sau. Ba câu sai đứng ngay trước câu đúng đối chứng trong tests.pl. Không tính các ca t01–t03 của đề.

## 6. Đối chiếu từng câu theo Mục 4.2–4.3

Thực hiện phương pháp thủ công của đề trên cả ba tập. Ví dụ s09:

~~~prolog
seed(s09, Tags, Tokens, Main),
findall(A, seed_alternative(s09, A), Alt),
Gold = [Main|Alt],
findall(T, phrase(s(T), Tokens), Ts),
length(Gold, Expected), length(Ts, Returned).
~~~

Đọc từng cây trong Gold và kiểm tra bằng phrase(s(GoldTree), Tokens). Có thể chọn từng cây bằng member(GoldTree, Gold) trong một truy vấn đầy đủ, rồi chạy once(phrase(s(GoldTree), Tokens)).

Với dữ liệu mới:

~~~prolog
derived(s02_loc, Parent, Transform, Tokens, Gold),
findall(T, phrase(s(T), Tokens), Ts), length(Gold, Expected), length(Ts, Returned).
~~~

~~~prolog
test_case(t07, Tokens, Gold),
findall(T, phrase(s(T), Tokens), Ts), length(Gold, Expected), length(Ts, Returned).
~~~

Điền các cột: Kỳ vọng = số cây chuẩn; Trả về = số cây sinh ra; Khớp = số cây chuẩn sinh ra được (mỗi cây chuẩn chỉ tính một lần); Thiếu = Kỳ vọng − Khớp; Thừa = Trả về − Khớp. Đạt khi cả thiếu và thừa bằng 0.

Nếu cùng một cây xuất hiện nhiều lần, các bản sao dư được tính vào Thừa. Không dùng sort/2 để loại trùng danh sách trả về trước khi đếm.

## 7. Chạy kiểm tra nhanh toàn bộ 47 ca

Các truy vấn dưới đây hỗ trợ rà soát nhanh trong console, không cần tạo chương trình phụ trợ. Không thay thế yêu cầu đối chiếu thủ công khi làm báo cáo.

### 7.1. 20 câu hạt giống

~~~prolog
forall(
    seed(Id, _, Tokens, Main),
    (findall(A, seed_alternative(Id, A), Alt),
     Gold = [Main|Alt],
     findall(T, phrase(s(T), Tokens), Actual),
     length(Gold, E), length(Actual, R),
     findall(G, (member(G, Gold), memberchk(G, Actual)), Matched),
     length(Matched, M),
     Missing is E-M, Extra is R-M,
     (Missing =:= 0, Extra =:= 0 -> Status = pass ; Status = fail),
     format('~w | ~w | ~w | ~w | ~w | ~w | ~w~n',
            [Id, E, R, M, Missing, Extra, Status]))
).
~~~

### 7.2. 18 câu phái sinh

~~~prolog
forall(
    derived(Id, _, _, Tokens, Gold),
    (findall(T, phrase(s(T), Tokens), Actual),
     length(Gold, E), length(Actual, R),
     findall(G, (member(G, Gold), memberchk(G, Actual)), Matched),
     length(Matched, M),
     Missing is E-M, Extra is R-M,
     (Missing =:= 0, Extra =:= 0 -> Status = pass ; Status = fail),
     format('~w | ~w | ~w | ~w | ~w | ~w | ~w~n',
            [Id, E, R, M, Missing, Extra, Status]))
).
~~~

### 7.3. 9 ca kiểm thử

~~~prolog
forall(
    test_case(Id, Tokens, Gold),
    (findall(T, phrase(s(T), Tokens), Actual),
     length(Gold, E), length(Actual, R),
     findall(G, (member(G, Gold), memberchk(G, Actual)), Matched),
     length(Matched, M),
     Missing is E-M, Extra is R-M,
     (Missing =:= 0, Extra =:= 0 -> Status = pass ; Status = fail),
     format('~w | ~w | ~w | ~w | ~w | ~w | ~w~n',
            [Id, E, R, M, Missing, Extra, Status]))
).
~~~

Thứ tự cột: ID | Kỳ vọng | Trả về | Khớp | Thiếu | Thừa | Trạng thái. Đọc từng dòng pass/fail; true ở cuối forall chỉ xác nhận vòng lặp hoàn tất, không tự chứng minh mọi ca đạt.

### 7.4. Xác nhận toàn bộ bộ test bằng một truy vấn

~~~prolog
findall(case(seed, I, T, [G|Alt]),
        (seed(I, _, T, G), findall(A, seed_alternative(I, A), Alt)), S),
findall(case(derived, I, T, G), derived(I, _, _, T, G), D),
findall(case(test, I, T, G), test_case(I, T, G), Q),
length(S, 20), length(D, 18), length(Q, 9),
append([S, D, Q], Cases),
length(Cases, Count),
findall(Set-Id,
        (member(case(Set, Id, Tokens, Gold), Cases),
         call_with_time_limit(2, findall(Tree, phrase(s(Tree), Tokens), Actual)),
         msort(Gold, E), msort(Actual, R), E \== R),
        Failed),
length(Failed, FailCount),
Passed is Count-FailCount,
format('TOTAL=~w PASS=~w FAIL=~w~n', [Count, Passed, FailCount]),
Failed == [].
~~~

Kỳ vọng: TOTAL=47 PASS=47 FAIL=0. msort/2 giữ các bản sao để phát hiện mơ hồ giả. Nếu truy vấn quá 2 giây ở một câu, cần kiểm tra nguyên nhân timeout; giới hạn này chỉ dùng khi rà soát.

## 8. Kết quả nghiệm thu đã ghi nhận và tổng hợp Mục 4.4

Kết quả ngày 05/12/2026 tại phiên bản mã nguồn 79cf1b1, xem đầy đủ 47 dòng ở [Requirement-Checklist.md](TaiLieu/Requirement-Checklist.md). README không phải lần chạy kiểm thử mới.

| Tập | Số câu | Đạt | Kỳ vọng | Trả về | Khớp | Thiếu | Thừa |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Hạt giống | 20 | 20 | 24 | 24 | 24 | 0 | 0 |
| Phái sinh | 18 | 18 | 22 | 22 | 22 | 0 | 0 |
| Kiểm thử | 9 | 9 | 9 | 9 | 9 | 0 | 0 |
| **Tổng** | **47** | **47** | **55** | **55** | **55** | **0** | **0** |

Theo hiện tượng hạt giống: H1 3/3, H2 17/17, H3 10/10, H4 6/6, H5 4/4. Một câu có thể thuộc nhiều hiện tượng, không cộng thành 20. Theo phép biến đổi: subst, neg, time, loc, dem, adjp đều 3/3.

Truy vấn tổng hợp theo hiện tượng:

~~~prolog
forall(member(H, [h1,h2,h3,h4,h5]),
    (findall(I, (seed(I, Tags, _, _), memberchk(H, Tags)), Ids),
     length(Ids, Total),
     findall(I, (seed(I, Tags, Tokens, G), memberchk(H, Tags),
                 findall(A, seed_alternative(I,A), Alt),
                 findall(T, phrase(s(T), Tokens), Actual),
                 msort([G|Alt], E), msort(Actual, R), E == R), PassedIds),
     length(PassedIds, Passed),
     format('~w: ~w/~w~n', [H, Passed, Total]))).
~~~

Truy vấn tổng hợp theo phép biến đổi:

~~~prolog
forall(member(K, [subst,neg,time,loc,dem,adjp]),
    (findall(I, derived(I, _, K, _, _), Ids), length(Ids, Total),
     findall(I, (derived(I, _, K, Tokens, Gold),
                 findall(T, phrase(s(T), Tokens), Actual),
                 msort(Gold,E), msort(Actual,R), E == R), PassedIds),
     length(PassedIds, Passed),
     format('~w: ~w/~w~n', [K, Passed, Total]))).
~~~

Nếu có lỗi, ghi mã câu, cây thiếu/thừa và xác định nguyên nhân từ văn phạm, cây chuẩn hoặc quy ước. Kiểm tra lại sau khi sửa. Tại lần nghiệm thu đã ghi nhận, không có lỗi trên 47 ca.

## 9. Tập kiểm tra ẩn — Mục 4.5

Giảng viên giữ riêng 10 câu thăm dò và 9 chuỗi phải bị bác bỏ. Không có tập này trong repository. Lần nghiệm thu trước có thêm 19 ca tự thăm dò đều đạt, nhưng không thay thế kết quả chấm ẩn. Có thể tự thay đổi câu trong các truy vấn Mục 4 để thử khả năng tổng quát, luôn tuân thủ lexicon và conventions; không gán sẵn đáp án theo ID hoặc câu.

## 10. Kiểm tra toàn vẹn và đóng gói — Mục 5–6

Trên PowerShell tại thư mục dự án:

~~~powershell
Get-FileHash lexicon.pl,corpus_seed.pl -Algorithm SHA256
~~~

| Tệp | SHA256 đối chiếu |
| --- | --- |
| lexicon.pl | FC7C75E928090526291413F84E0FA6E2E6AEAA253794376A0E64160984F9F21D |
| corpus_seed.pl | 3EA7ACBB95AF8DC95A5A68EE7D052FD5C98B38CEC1BFDAF4DB516CBE736C3B3A |

Giữ nguyên từng byte của hai file gốc. Không sửa từ vựng để làm cho test qua.

| Yêu cầu | Minh chứng / trạng thái |
| --- | --- |
| CFG (2,0 điểm) | CFG-Design.md; ví dụ từng luật, mơ hồ, đệ quy trái |
| DCG (2,5 điểm) | grammar.pl; kiểm thử H1–H5 và 47 ca |
| Tham số phụ (1,0 điểm) | Frame, Class và cặp đối chứng |
| Phái sinh (1,5 điểm) | derived.pl, 18 ca |
| Bộ test (1,0 điểm) | tests.pl, 9 ca |
| Đối chiếu và lỗi (1,0 điểm) | Requirement-Checklist.md và bảng kết quả; cần đưa vào báo cáo |
| Hình thức (1,0 điểm) | Cần hoàn tất report.pdf và ZIP |

Chưa có report.pdf trong repository tại thời điểm soạn README. Điểm thực tế do giảng viên quyết định. Báo cáo cần đúng mẫu, có bảng CFG–DCG từng luật, kết quả từng câu, tổng hợp và đóng góp thành viên. Tuân thủ quy định liêm chính học thuật và trích dẫn nguồn ở trang cuối đề.

Sau khi tự hoàn thành báo cáo, nộp ZIP theo tên MSSV_DCG.zip (hoặc MSSV1_MSSV2_DCG.zip nếu làm cặp). Sáu file bắt buộc đặt cùng thư mục:

~~~text
report.pdf
grammar.pl
lexicon.pl
corpus_seed.pl
derived.pl
tests.pl
~~~

Không cần đưa README, .git, TaiLieu hay chương trình phụ trợ vào ZIP. Giải nén thử vào thư mục khác, mở SWI-Prolog tại đó, nạp lại bốn tệp grammar, corpus_seed, derived, tests và chạy Mục 7. Xác minh lại SHA256 hai tệp gốc trước khi nộp.
