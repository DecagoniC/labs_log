% -*- coding: utf-8 -*-
% Лабораторная работа № 2, уровень 2.
% База знаний: расписание занятий на одну учебную неделю.
%
% Имена в латинице — для совместимости SWI-Prolog под Windows; соответствие заданию:
%   zanyatie/6          — занятие/6
%   svobodna_auditoriya/3 — свободна_аудитория/3
%   nagruzka_gruppy/2   — нагрузка_группы/2
%   okna_v_raspisanii/2 — окна_в_расписании/2
%   net_konfliktov_grupp/0, net_konfliktov_prepodavateley/0, net_konfliktov_auditoriy/0
%   dni_s_minimumom_par/2, peregruzhennye_prepodavately/1, mozhno_perestavit/2
%
% Основной факт (в коде zanyatie/6 — соответствует занятие/6 из задания):
% zanyatie(Группа, Предмет, Преподаватель, День, Пара, Аудитория).
% Пара — целое 1..6. День — atom mon..fri.

:- use_module(library(lists)).

% ---------- Домены ----------
day(mon).
day(tue).
day(wed).
day(thu).
day(fri).

slot(1).
slot(2).
slot(3).
slot(4).
slot(5).
slot(6).

week_slot(D, S) :- day(D), slot(S).

% ---------- Группы (5), предметы (10), преподаватели (5), аудитории (10) ----------
group(g21a).
group(g21b).
group(g22a).
group(g22b).
group(g23a).

subject(prog).
subject(db).
subject(os).
subject(net).
subject(math).
subject(eng).
subject(phys).
subject(hist).
subject(econ).
subject(logic).

teacher(ivanov).
teacher(petrov).
teacher(sidorov).
teacher(kozlov).
teacher(volkova).

room(r101).
room(r102).
room(r103).
room(r104).
room(r105).
room(r106).
room(r107).
room(r108).
room(r109).
room(r110).

% Вместимость аудитории (мест)
capacity(r101, 30).
capacity(r102, 35).
capacity(r103, 40).
capacity(r104, 45).
capacity(r105, 50).
capacity(r106, 60).
capacity(r107, 70).
capacity(r108, 80).
capacity(r109, 90).
capacity(r110, 120).

% Численность группы
group_size(g21a, 28).
group_size(g21b, 30).
group_size(g22a, 26).
group_size(g22b, 32).
group_size(g23a, 24).

% Оборудование: лаборатория (lab) или обычная (std)
% Тип аудитории: lab — можно проводить лабораторные предметы; std — только лекции/семинары.
room_type(r101, lab).
room_type(r102, lab).
room_type(r103, lab).
room_type(r104, lab).
room_type(r105, lab).
room_type(r106, lab).
room_type(r107, lab).
room_type(r108, lab).
room_type(r109, lab).
room_type(r110, lab).

% Предмет требует лабораторию
needs_lab(db).
needs_lab(os).
needs_lab(net).
needs_lab(prog).

% Длительность одной пары в учётных часах (нагрузка преподавателя)
hours_per_slot(2).

% ---------- Занятия ----------
% 5 групп × 14 пар = 70 фактов. В каждом занятом слоте (день, пара) ровно пять занятий:
% разные группы, разные преподаватели, разные аудитории.
% Нагрузка преподавателей плотная: при 2 ч на пару все преподаватели > 20 ч/нед.

zanyatie(g21a, prog, ivanov, mon, 1, r101).
zanyatie(g21b, db, petrov, mon, 1, r102).
zanyatie(g22a, os, sidorov, mon, 1, r103).
zanyatie(g22b, net, kozlov, mon, 1, r104).
zanyatie(g23a, math, volkova, mon, 1, r105).

zanyatie(g21a, eng, petrov, mon, 2, r106).
zanyatie(g21b, phys, sidorov, mon, 2, r107).
zanyatie(g22a, hist, kozlov, mon, 2, r108).
zanyatie(g22b, econ, volkova, mon, 2, r109).
zanyatie(g23a, logic, ivanov, mon, 2, r110).

zanyatie(g21a, db, sidorov, mon, 3, r101).
zanyatie(g21b, os, kozlov, mon, 3, r102).
zanyatie(g22a, net, volkova, mon, 3, r103).
zanyatie(g22b, math, ivanov, mon, 3, r104).
zanyatie(g23a, prog, petrov, mon, 3, r105).

zanyatie(g21a, os, kozlov, tue, 1, r106).
zanyatie(g21b, net, volkova, tue, 1, r107).
zanyatie(g22a, math, ivanov, tue, 1, r108).
zanyatie(g22b, prog, petrov, tue, 1, r109).
zanyatie(g23a, db, sidorov, tue, 1, r110).

zanyatie(g21a, net, volkova, tue, 2, r101).
zanyatie(g21b, math, ivanov, tue, 2, r102).
zanyatie(g22a, prog, petrov, tue, 2, r103).
zanyatie(g22b, db, sidorov, tue, 2, r104).
zanyatie(g23a, os, kozlov, tue, 2, r105).

zanyatie(g21a, math, ivanov, tue, 3, r106).
zanyatie(g21b, prog, petrov, tue, 3, r107).
zanyatie(g22a, db, sidorov, tue, 3, r108).
zanyatie(g22b, os, kozlov, tue, 3, r109).
zanyatie(g23a, net, volkova, tue, 3, r110).

zanyatie(g21a, prog, petrov, wed, 1, r101).
zanyatie(g21b, db, sidorov, wed, 1, r102).
zanyatie(g22a, os, kozlov, wed, 1, r103).
zanyatie(g22b, net, volkova, wed, 1, r104).
zanyatie(g23a, math, ivanov, wed, 1, r105).

zanyatie(g21a, phys, sidorov, wed, 2, r106).
zanyatie(g21b, hist, kozlov, wed, 2, r107).
zanyatie(g22a, econ, volkova, wed, 2, r108).
zanyatie(g22b, logic, ivanov, wed, 2, r109).
zanyatie(g23a, eng, petrov, wed, 2, r110).

zanyatie(g21a, hist, kozlov, wed, 3, r101).
zanyatie(g21b, econ, volkova, wed, 3, r102).
zanyatie(g22a, logic, ivanov, wed, 3, r103).
zanyatie(g22b, eng, petrov, wed, 3, r104).
zanyatie(g23a, phys, sidorov, wed, 3, r105).

zanyatie(g21a, econ, volkova, thu, 1, r106).
zanyatie(g21b, logic, ivanov, thu, 1, r107).
zanyatie(g22a, eng, petrov, thu, 1, r108).
zanyatie(g22b, phys, sidorov, thu, 1, r109).
zanyatie(g23a, hist, kozlov, thu, 1, r110).

zanyatie(g21a, logic, ivanov, thu, 2, r101).
zanyatie(g21b, eng, petrov, thu, 2, r102).
zanyatie(g22a, phys, sidorov, thu, 2, r103).
zanyatie(g22b, hist, kozlov, thu, 2, r104).
zanyatie(g23a, econ, volkova, thu, 2, r105).

zanyatie(g21a, eng, petrov, thu, 3, r106).
zanyatie(g21b, phys, sidorov, thu, 3, r107).
zanyatie(g22a, hist, kozlov, thu, 3, r108).
zanyatie(g22b, econ, volkova, thu, 3, r109).
zanyatie(g23a, logic, ivanov, thu, 3, r110).

zanyatie(g21a, phys, sidorov, fri, 1, r101).
zanyatie(g21b, hist, kozlov, fri, 1, r102).
zanyatie(g22a, econ, volkova, fri, 1, r103).
zanyatie(g22b, logic, ivanov, fri, 1, r104).
zanyatie(g23a, eng, petrov, fri, 1, r105).

zanyatie(g21a, econ, volkova, fri, 2, r106).
zanyatie(g21b, logic, ivanov, fri, 2, r107).
zanyatie(g22a, eng, petrov, fri, 2, r108).
zanyatie(g22b, phys, sidorov, fri, 2, r109).
zanyatie(g23a, hist, kozlov, fri, 2, r110).

% ---------- Уровень 1 ----------

% svobodna_auditoriya(+Аудитория, +День, +Пара)
svobodna_auditoriya(R, D, P) :-
    room(R), day(D), slot(P),
    \+ zanyatie(_, _, _, D, P, R).

% nagruzka_gruppy(+Группа, ?Число_пар)
nagruzka_gruppy(G, N) :-
    group(G),
    findall(1, zanyatie(G, _, _, _, _, _), L),
    length(L, N).

% okna_v_raspisanii(+Группа, ?Число_окон): пустые пары между первой и последней парой дня
okna_v_raspisanii(G, W) :-
    group(G),
    findall(D, day(D), Days),
    maplist(okna_po_dnyu(G), Days, Ws),
    sum_list(Ws, W).

okna_po_dnyu(G, D, Wd) :-
    findall(P, zanyatie(G, _, _, D, P, _), Ps0),
    sort(Ps0, Ps),
    (   Ps = []
    ->  Wd = 0
    ;   okna_mezhdu_parami(Ps, Wd)
    ).

okna_mezhdu_parami([_], 0) :- !.
okna_mezhdu_parami([A, B | T], W) :-
    Gap is B - A - 1,
    (   Gap > 0
    ->  G0 = Gap
    ;   G0 = 0
    ),
    okna_mezhdu_parami([B | T], Wt),
    W is G0 + Wt.

% ---------- Уровень 2: валидация ----------

net_konfliktov_grupp :-
    \+ ( week_slot(D, P),
         group(G),
         findall(1, zanyatie(G, _, _, D, P, _), L),
         length(L, N),
         N > 1
       ).

net_konfliktov_prepodavateley :-
    \+ ( week_slot(D, P),
         teacher(T),
         findall(1, zanyatie(_, _, T, D, P, _), L),
         length(L, N),
         N > 1
       ).

% Нет двойного бронирования аудитории; вместимость; тип помещения для лабораторных предметов
net_konfliktov_auditoriy :-
    \+ ( week_slot(D, P),
         room(R),
         findall(1, zanyatie(_, _, _, D, P, R), L),
         length(L, N),
         N > 1
       ),
    \+ narushenie_vmestimosti,
    \+ narushenie_oborudovaniya.

narushenie_vmestimosti :-
    zanyatie(G, _, _, _, _, R),
    group_size(G, S),
    capacity(R, C),
    S > C.

narushenie_oborudovaniya :-
    zanyatie(_, Sub, _, _, _, R),
    needs_lab(Sub),
    room_type(R, std).

raspisanie_korrektno :-
    net_konfliktov_grupp,
    net_konfliktov_prepodavateley,
    net_konfliktov_auditoriy.

% ---------- Уровень 2: аналитика ----------

count_pairs_day(G, D, N) :-
    findall(1, zanyatie(G, _, _, D, _, _), L),
    length(L, N).

% Дни с минимальным числом пар у группы (при равенстве — все)
dni_s_minimumom_par(G, Days) :-
    group(G),
    findall(N, ( day(D), count_pairs_day(G, D, N) ), Ns),
    Ns \= [],
    min_member(Min, Ns),
    findall(D, ( day(D), count_pairs_day(G, D, Min) ), Days).

chasy_prepodavatela(T, H) :-
    teacher(T),
    hours_per_slot(K),
    findall(1, zanyatie(_, _, T, _, _, _), L),
    length(L, N),
    H is N * K.

peregruzhennye_prepodavately(Teachers) :-
    findall(T, ( teacher(T), chasy_prepodavatela(T, H), H > 20 ), Teachers).

% Обмен только временем (день и номер пары); аудитории и состав занятий не меняются.
% Проверяется отсутствие конфликтов с остальными фактами.
mozhno_perestavit(L1, L2) :-
    L1 = zanyatie(G1, Su1, T1, D1, P1, R1),
    L2 = zanyatie(G2, Su2, T2, D2, P2, R2),
    zanyatie(G1, Su1, T1, D1, P1, R1),
    zanyatie(G2, Su2, T2, D2, P2, R2),
    L1 \== L2,
    (D1, P1) \== (D2, P2),
    \+ swap_clash(G1, T1, R1, D2, P2, L1, L2),
    \+ swap_clash(G2, T2, R2, D1, P1, L1, L2).

swap_clash(G, T, R, Dn, Pn, L1, L2) :-
    zanyatie(Gx, _, Tx, Dn, Pn, Rx),
    Lx = zanyatie(Gx, _, Tx, Dn, Pn, Rx),
    \+ memberchk(Lx, [L1, L2]),
    ( Gx = G
    ; Tx = T
    ; Rx = R
    ).
