:- encoding(utf8).
:- ensure_loaded(lexicon).

% S: cau thuong, cau co trang ngu thoi gian, PP gan vao S.
s(s(NP, VP)) --> np(NP, _), vp(VP, _).
s(s(NP, VP, PP)) --> np(NP, _), vp(VP, bare), pp(PP).
s(s(T, ',', NP, VP)) --> advp_time(T), [','], np(NP, _), vp(VP, _).
s(s(T, ',', NP, VP, PP)) -->
    advp_time(T), [','], np(NP, _), vp(VP, bare), pp(PP).

% NP: tham so thu hai la lop cua danh tu trung tam.
np(np(PN), person_noun) --> pn(PN).
np(NP, Class) --> np_nominal(NP, Class).
np(np(DET, NP), Class) --> det(DET), np_nominal(NP, Class).

np_nominal(NP, Class) --> np_common(NP, Class).
np_nominal(NP, object_noun) --> np_unit(NP).
np_nominal(np(N, NP), person_noun) -->
    n(N, title_noun), np_common(NP, person_noun).

np_common(np(N), Class) --> common_noun(N, Class).
np_common(np(N, ADJP), Class) --> common_noun(N, Class), adjp(ADJP).
np_common(np(N, DEM), Class) --> common_noun(N, Class), dem(DEM).
np_common(np(N, ADJP, DEM), Class) -->
    common_noun(N, Class), adjp(ADJP), dem(DEM).

% Doc UN N truoc, sau do moi dung NP ngoai; khong de quy trai.
np_unit(np(UN, N)) --> unit_pair(UN, N).
np_unit(np(np(UN, N), ADJP)) --> unit_pair(UN, N), adjp(ADJP).
np_unit(np(np(UN, N), DEM)) --> unit_pair(UN, N), dem(DEM).
np_unit(np(np(UN, N), ADJP, DEM)) -->
    unit_pair(UN, N), adjp(ADJP), dem(DEM).

unit_pair(un(U), n(N)) -->
    un(un(U)), n(n(N), object_noun), { unit_for(U, N) }.

common_noun(N, person_noun) --> n(N, person_noun).
common_noun(N, object_noun) --> n(N, object_noun).
common_noun(N, place_noun) --> n(N, place_noun).

% VP: bare khong co PP, loc co PP gan vao VP.
% Lop dong tu phai khop voi khung bo ngu.
vp(vp(V), bare) -->
    v(V, intransitive).
vp(vp(V, NP), bare) -->
    v(V, transitive), np(NP, _).
vp(vp(V, VP), bare) -->
    v(V, vp_complement_verb), vp_complement(VP).
vp(vp(ADVP, V), bare) -->
    advp(ADVP, V), v(V, intransitive).
vp(vp(ADVP, V, NP), bare) -->
    advp(ADVP, V), v(V, transitive), np(NP, _).
vp(vp(ADVP, V, VP), bare) -->
    advp(ADVP, V), v(V, vp_complement_verb), vp_complement(VP).
vp(vp(NEG, V), bare) -->
    neg(NEG), v(V, intransitive).
vp(vp(NEG, V, NP), bare) -->
    neg(NEG), v(V, transitive), np(NP, _).
vp(vp(NEG, V, VP), bare) -->
    neg(NEG), v(V, vp_complement_verb), vp_complement(VP).
vp(vp(ADVP, NEG, V), bare) -->
    advp(ADVP, V), neg(NEG), v(V, intransitive).
vp(vp(ADVP, NEG, V, NP), bare) -->
    advp(ADVP, V), neg(NEG), v(V, transitive), np(NP, _).
vp(vp(ADVP, NEG, V, VP), bare) -->
    advp(ADVP, V), neg(NEG), v(V, vp_complement_verb), vp_complement(VP).
vp(vp(V, PP), loc) -->
    v(V, intransitive), pp(PP).
vp(vp(V, NP, PP), loc) -->
    v(V, transitive), np(NP, _), pp(PP).
vp(vp(V, VP, PP), loc) -->
    v(V, vp_complement_verb), vp_complement(VP), pp(PP).
vp(vp(ADVP, V, PP), loc) -->
    advp(ADVP, V), v(V, intransitive), pp(PP).
vp(vp(ADVP, V, NP, PP), loc) -->
    advp(ADVP, V), v(V, transitive), np(NP, _), pp(PP).
vp(vp(ADVP, V, VP, PP), loc) -->
    advp(ADVP, V), v(V, vp_complement_verb), vp_complement(VP), pp(PP).
vp(vp(NEG, V, PP), loc) -->
    neg(NEG), v(V, intransitive), pp(PP).
vp(vp(NEG, V, NP, PP), loc) -->
    neg(NEG), v(V, transitive), np(NP, _), pp(PP).
vp(vp(NEG, V, VP, PP), loc) -->
    neg(NEG), v(V, vp_complement_verb), vp_complement(VP), pp(PP).
vp(vp(ADVP, NEG, V, PP), loc) -->
    advp(ADVP, V), neg(NEG), v(V, intransitive), pp(PP).
vp(vp(ADVP, NEG, V, NP, PP), loc) -->
    advp(ADVP, V), neg(NEG), v(V, transitive), np(NP, _), pp(PP).
vp(vp(ADVP, NEG, V, VP, PP), loc) -->
    advp(ADVP, V), neg(NEG), v(V, vp_complement_verb), vp_complement(VP), pp(PP).

% VP bo ngu cua dong tu thich: chi V hoac V NP.
vp_complement(vp(V)) --> v(V, intransitive).
vp_complement(vp(V, NP)) --> v(V, transitive), np(NP, _).

% PP chi noi chon.
pp(pp(P, NP)) --> p(P), np(NP, place_noun).

% Cum pho tu va cum tinh tu.
advp(advp(ADV), _) --> adv(ADV, aspect_adverb).
advp(advp(ADV), v(W)) -->
    adv(ADV, degree_adverb), { entry(W, vp_complement_verb) }.

adjp(adjp(ADJ)) --> adj(ADJ).
adjp(adjp(ADV, ADJ)) --> adv(ADV, degree_adverb), adj(ADJ).

det(det(W)) --> [W], { entry(W, determiner) }.
det(det(CD)) --> cd(CD).

% Tu vung: chi tra cuu cac lop trong lexicon.pl.
pn(pn(W)) --> [W], { entry(W, proper_name) }.
pn(pn(W)) --> [W], { entry(W, pronoun) }.
n(n(W), Class) --> [W], { entry(W, Class) }.
un(un(W)) --> [W], { entry(W, unit_noun) }.
v(v(W), Frame) --> [W], { entry(W, Frame) }.
adv(adv(W), Class) --> [W], { entry(W, Class) }.
neg(neg(W)) --> [W], { entry(W, negation) }.
adj(adj(W)) --> [W], { entry(W, adjective) }.
cd(cd(W)) --> [W], { entry(W, cardinal) }.
dem(dem(W)) --> [W], { entry(W, demonstrative) }.
p(p(W)) --> [W], { entry(W, preposition) }.
advp_time(advp_time(W)) --> [W], { entry(W, time_adverb) }.
