:- encoding(utf8).

% Du lieu phai sinh tu cau hat giong: derived/5.

% Thay mot muc tu cung lop.
derived('s01_subst', 's01', subst,
    ['hoa', 'đang', 'mỉm cười'],
    [
     s(np(pn('hoa')), vp(advp(adv('đang')), v('mỉm cười')))
    ]).

derived('s04_subst', 's04', subst,
    ['minh', 'mượn', 'hai', 'quyển', 'sách', 'mới'],
    [
     s(np(pn('minh')), vp(v('mượn'), np(det(cd('hai')), np(np(un('quyển'), n('sách')), adjp(adj('mới'))))))
    ]).

derived('s09_subst', 's09', subst,
    ['sáng nay', ',', 'an', 'học', 'bài', 'ở', 'thư viện'],
    [
     s(advp_time('sáng nay'), ',', np(pn('an')), vp(v('học'), np(n('bài')), pp(p('ở'), np(n('thư viện'))))),
     s(advp_time('sáng nay'), ',', np(pn('an')), vp(v('học'), np(n('bài'))), pp(p('ở'), np(n('thư viện'))))
    ]).


% Them phu dinh vao VP bat dau bang dong tu.
derived('s04_neg', 's04', neg,
    ['minh', 'không', 'mượn', 'hai', 'cuốn', 'sách', 'mới'],
    [
     s(np(pn('minh')), vp(neg('không'), v('mượn'), np(det(cd('hai')), np(np(un('cuốn'), n('sách')), adjp(adj('mới'))))))
    ]).

derived('s17_neg', 's17', neg,
    ['sinh viên', 'này', 'chưa', 'mượn', 'một', 'cuốn', 'sách'],
    [
     s(np(n('sinh viên'), dem('này')), vp(neg('chưa'), v('mượn'), np(det(cd('một')), np(un('cuốn'), n('sách')))))
    ]).

derived('s19_neg', 's19', neg,
    ['tuần trước', ',', 'minh', 'không', 'trả', 'tạp chí'],
    [
     s(advp_time('tuần trước'), ',', np(pn('minh')), vp(neg('không'), v('trả'), np(n('tạp chí'))))
    ]).


% Them trang ngu thoi gian va dau phay.
derived('s01_time', 's01', time,
    ['sáng nay', ',', 'lan', 'đang', 'mỉm cười'],
    [
     s(advp_time('sáng nay'), ',', np(pn('lan')), vp(advp(adv('đang')), v('mỉm cười')))
    ]).

derived('s05_time', 's05', time,
    ['hôm qua', ',', 'hoa', 'đã', 'trả', 'sách'],
    [
     s(advp_time('hôm qua'), ',', np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách'))))
    ]).

derived('s13_time', 's13', time,
    ['hôm nay', ',', 'lan', 'không', 'đọc', 'sách'],
    [
     s(advp_time('hôm nay'), ',', np(pn('lan')), vp(neg('không'), v('đọc'), np(n('sách'))))
    ]).


% Them PP noi chon, giu ca hai cach gan.
derived('s02_loc', 's02', loc,
    ['các', 'sinh viên', 'đang', 'làm', 'bài', 'trong', 'lớp'],
    [
     s(np(det('các'), np(n('sinh viên'))), vp(advp(adv('đang')), v('làm'), np(n('bài')), pp(p('trong'), np(n('lớp'))))),
     s(np(det('các'), np(n('sinh viên'))), vp(advp(adv('đang')), v('làm'), np(n('bài'))), pp(p('trong'), np(n('lớp'))))
    ]).

derived('s05_loc', 's05', loc,
    ['hoa', 'đã', 'trả', 'sách', 'ở', 'thư viện'],
    [
     s(np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách')), pp(p('ở'), np(n('thư viện'))))),
     s(np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách'))), pp(p('ở'), np(n('thư viện'))))
    ]).

derived('s18_loc', 's18', loc,
    ['an', 'tìm', 'ba', 'quyển', 'sách', 'cũ', 'tại', 'thư viện'],
    [
     s(np(pn('an')), vp(v('tìm'), np(det(cd('ba')), np(np(un('quyển'), n('sách')), adjp(adj('cũ')))), pp(p('tại'), np(n('thư viện'))))),
     s(np(pn('an')), vp(v('tìm'), np(det(cd('ba')), np(np(un('quyển'), n('sách')), adjp(adj('cũ'))))), pp(p('tại'), np(n('thư viện'))))
    ]).


% Them chi dinh tu vao NP tan ngu.
derived('s05_dem', 's05', dem,
    ['hoa', 'đã', 'trả', 'sách', 'đó'],
    [
     s(np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách'), dem('đó'))))
    ]).

derived('s17_dem', 's17', dem,
    ['sinh viên', 'này', 'mượn', 'một', 'cuốn', 'sách', 'đó'],
    [
     s(np(n('sinh viên'), dem('này')), vp(v('mượn'), np(det(cd('một')), np(np(un('cuốn'), n('sách')), dem('đó')))))
    ]).

derived('s20_dem', 's20', dem,
    ['nam', 'không', 'mượn', 'tờ', 'báo', 'này'],
    [
     s(np(pn('nam')), vp(neg('không'), v('mượn'), np(np(un('tờ'), n('báo')), dem('này'))))
    ]).


% Them cum tinh tu vao NP tan ngu.
derived('s02_adjp', 's02', adjp,
    ['các', 'sinh viên', 'đang', 'làm', 'bài', 'khó'],
    [
     s(np(det('các'), np(n('sinh viên'))), vp(advp(adv('đang')), v('làm'), np(n('bài'), adjp(adj('khó')))))
    ]).

derived('s13_adjp', 's13', adjp,
    ['lan', 'không', 'đọc', 'sách', 'hay'],
    [
     s(np(pn('lan')), vp(neg('không'), v('đọc'), np(n('sách'), adjp(adj('hay')))))
    ]).

derived('s20_adjp', 's20', adjp,
    ['nam', 'không', 'mượn', 'tờ', 'báo', 'cũ'],
    [
     s(np(pn('nam')), vp(neg('không'), v('mượn'), np(np(un('tờ'), n('báo')), adjp(adj('cũ')))))
    ]).

