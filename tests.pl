:- encoding(utf8).

% Cac ca kiem thu: test_case/3.

% Mo ho: PP gan vao VP hoac S.
test_case(t04,
    ['an', 'đang', 'làm việc', 'ở', 'nhà'],
    [
     s(np(pn('an')), vp(advp(adv('đang')), v('làm việc'), pp(p('ở'), np(n('nhà'))))),
     s(np(pn('an')), vp(advp(adv('đang')), v('làm việc')), pp(p('ở'), np(n('nhà'))))
    ]).

test_case(t05,
    ['tối qua', ',', 'hoa', 'đọc', 'tạp chí', 'trong', 'thư viện'],
    [
     s(advp_time('tối qua'), ',', np(pn('hoa')), vp(v('đọc'), np(n('tạp chí')), pp(p('trong'), np(n('thư viện'))))),
     s(advp_time('tối qua'), ',', np(pn('hoa')), vp(v('đọc'), np(n('tạp chí'))), pp(p('trong'), np(n('thư viện'))))
    ]).

test_case(t06,
    ['minh', 'chưa', 'tìm', 'cuốn', 'sách', 'mới', 'ở', 'lớp'],
    [
     s(np(pn('minh')), vp(neg('chưa'), v('tìm'), np(np(un('cuốn'), n('sách')), adjp(adj('mới'))), pp(p('ở'), np(n('lớp'))))),
     s(np(pn('minh')), vp(neg('chưa'), v('tìm'), np(np(un('cuốn'), n('sách')), adjp(adj('mới')))), pp(p('ở'), np(n('lớp'))))
    ]).


% Cap toi thieu 1: danh tu chi don vi va danh tu trung tam.
test_case(t07,
    ['an', 'mượn', 'quyển', 'báo'],
    []).

test_case(t08,
    ['an', 'mượn', 'tờ', 'báo'],
    [
     s(np(pn('an')), vp(v('mượn'), np(un('tờ'), n('báo'))))
    ]).


% Cap toi thieu 2: khung noi dong tu / ngoai dong tu.
test_case(t09,
    ['minh', 'mỉm cười', 'tạp chí'],
    []).

test_case(t10,
    ['minh', 'xem', 'tạp chí'],
    [
     s(np(pn('minh')), vp(v('xem'), np(n('tạp chí'))))
    ]).


% Cap toi thieu 3: dau phay sau trang ngu thoi gian.
test_case(t11,
    ['tuần trước', 'lan', 'nghỉ'],
    []).

test_case(t12,
    ['tuần trước', ',', 'lan', 'nghỉ'],
    [
     s(advp_time('tuần trước'), ',', np(pn('lan')), vp(v('nghỉ')))
    ]).

