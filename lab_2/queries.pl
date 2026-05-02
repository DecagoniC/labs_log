% -*- coding: utf-8 -*-
% Тестовые и демонстрационные запросы к lab_2/schedule.pl
% Запуск из каталога lab_2: swipl -s queries.pl
% Либо: swipl -s lab_2/queries.pl (из корня репозитория)

:- prolog_load_context(file, Here),
   file_directory_name(Here, Dir),
   directory_file_path(Dir, 'schedule.pl', Schedule),
   consult(Schedule).

% ---------- Уровень 1: не менее 10 запросов ----------

% 1) Когда у группы g21a предмет prog?
% ?- zanyatie(g21a, prog, _, D, P, _).

% 2) Свободна ли аудитория r106 в среду на 2-й паре (условно «около 10:30»; пары нумеруются 1..6)?
% ?- svobodna_auditoriya(r106, wed, 2).

% 3) Какие аудитории свободны в среду на 1-й паре?
% ?- room(R), svobodna_auditoriya(R, wed, 1).

% 4) У каких групп занятия ведёт ivanov? (список без дубликатов)
% ?- setof(G, P^D^R^Su^zanyatie(G, Su, ivanov, D, P, R), Groups).

% 5) Сколько пар в неделю у группы g22b?
% ?- nagruzka_gruppy(g22b, N).

% 6) В какие дни у преподавателя kozlov нет занятий?
% ?- day(D), \+ zanyatie(_, _, kozlov, D, _, _).

% 7) Число «окон» в расписании группы g21a
% ?- okna_v_raspisanii(g21a, W).

% 8) Одна свободная аудитория в пятницу, 3-я пара
% ?- svobodna_auditoriya(R, fri, 3).

% 9) Все занятия группы g23a в понедельник
% ?- zanyatie(g23a, Sub, T, mon, P, R).

% 10) Кто ведёт математику у g22a?
% ?- zanyatie(g22a, math, T, _, _, _).

% 11) Сколько пар у petrov в четверг?
% ?- findall(1, zanyatie(_, _, petrov, thu, _, _), L), length(L, N).

% ---------- Уровень 2: валидация и анализ ----------

% 12) Нет конфликтов по группам
% ?- net_konfliktov_grupp.

% 13) Нет конфликтов по преподавателям
% ?- net_konfliktov_prepodavateley.

% 14) Нет конфликтов по аудиториям (включая вместимость и тип помещения)
% ?- net_konfliktov_auditoriy.

% 15) Полная проверка
% ?- raspisanie_korrektno.

% 16) Дни с минимальным числом пар для g21a (ожидается пятница — 2 пары)
% ?- dni_s_minimumom_par(g21a, Days).

% 17) Перегруженные преподаватели (> 20 учётных часов при 2 ч на пару)
% ?- peregruzhennye_prepodavately(Ts).

% 18) Учётные часы преподавателя
% ?- chasy_prepodavatela(ivanov, H).

% 19) Пара занятий, которые можно поменять местами по времени без конфликтов (пример из первого решения)
% ?- mozhno_perestavit(L1, L2).

% 20) Конкретная проверка обмена двух известных фактов
% ?- mozhno_perestavit(zanyatie(g21a,prog,ivanov,mon,1,r101), zanyatie(g21a,math,ivanov,tue,3,r106)).
