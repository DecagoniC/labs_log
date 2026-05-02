% =========================
% ФАКТЫ: ПОЛ
% =========================
male(ivan).
male(petr).
male(alex).
male(dmitry).
male(nikolai).
male(sergey).

female(maria).
female(elena).
female(anna).
female(olga).
female(irina).
female(svetlana).

% =========================
% ФАКТЫ: РОДИТЕЛИ
% =========================
parent(ivan, petr).
parent(maria, petr).

parent(ivan, elena).
parent(maria, elena).

parent(petr, alex).
parent(anna, alex).

parent(petr, olga).
parent(anna, olga).

parent(elena, dmitry).
parent(nikolai, dmitry).

parent(elena, irina).
parent(nikolai, irina).

parent(alex, sergey).
parent(svetlana, sergey).

% =========================
% ДОП. АТРИБУТЫ
% =========================
birth(ivan, 1940).
birth(maria, 1945).
birth(petr, 1965).
birth(elena, 1968).
birth(anna, 1967).
birth(nikolai, 1960).
birth(alex, 1990).
birth(olga, 1992).
birth(dmitry, 1995).
birth(irina, 1998).
birth(sergey, 2015).
birth(svetlana, 1992).

profession(ivan, engineer).
profession(maria, teacher).
profession(petr, doctor).
profession(anna, lawyer).
profession(alex, programmer).
profession(olga, designer).

% =========================
% БАЗОВЫЕ ПРАВИЛА
% =========================
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).

% =========================
% БРАТ / СЕСТРА
% =========================
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).

% =========================
% ДЕД / БАБУШКА
% =========================
grandfather(X, Y) :-
    male(X),
    parent(X, Z),
    parent(Z, Y).

grandmother(X, Y) :-
    female(X),
    parent(X, Z),
    parent(Z, Y).

% =========================
% РЕКУРСИЯ
% =========================
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

descendant(X, Y) :- ancestor(Y, X).

% =========================
% ДВОЮРОДНЫЕ
% =========================
cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

% =========================
% ПОКОЛЕНИЕ (от корня)
% =========================
generation(X, 0) :-
    \+ parent(_, X).

generation(X, N) :-
    parent(P, X),
    generation(P, N1),
    N is N1 + 1.

% =========================
% ОБЩИЙ ПРЕДОК
% =========================
common_ancestor(X, Y, A) :-
    ancestor(A, X),
    ancestor(A, Y).

% ближайший общий предок
nearest_common_ancestor(X, Y, A) :-
    common_ancestor(X, Y, A),
    \+ (common_ancestor(X, Y, A2),
        A \= A2,
        ancestor(A2, A)).

% =========================
% СТЕПЕНЬ РОДСТВА (расстояние)
% =========================
relation_path(X, Y, [X, Y]) :-
    parent(X, Y);
    parent(Y, X).

relation_path(X, Y, [X | Path]) :-
    (parent(X, Z); parent(Z, X)),
    relation_path(Z, Y, Path),
    \+ member(X, Path).

degree_of_relation(X, Y, D) :-
    relation_path(X, Y, Path),
    length(Path, L),
    D is L - 1.

% =========================
% ВАЛИДАЦИЯ
% =========================

% Проверка: нет циклов
no_cycles :-
    \+ (ancestor(X, X)).

% Родитель старше ребёнка
valid_ages :-
    \+ (parent(P, C),
        birth(P, BP),
        birth(C, BC),
        BP >= BC).

% Общая проверка
valid :-
    no_cycles,
    valid_ages.