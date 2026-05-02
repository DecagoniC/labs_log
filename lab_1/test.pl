:- consult('family.pl').

% ===== БАЗОВЫЕ =====
% ?- father(ivan, petr).       % true
% ?- mother(maria, elena).     % true

% ===== РЕКУРСИЯ =====
% ?- ancestor(ivan, sergey).   % true
% ?- descendant(sergey, ivan). % true

% ===== ДВОЮРОДНЫЕ =====
% ?- cousin(alex, dmitry).     % true

% ===== ПОКОЛЕНИЕ =====
% ?- generation(ivan, N).      % N = 0
% ?- generation(alex, N).      % N = 2

% ===== ОБЩИЙ ПРЕДОК =====
% ?- nearest_common_ancestor(alex, olga, A).  % A = petr

% ===== СТЕПЕНЬ РОДСТВА =====
% ?- degree_of_relation(ivan, sergey, D).     % D = 3

% ===== ВАЛИДАЦИЯ =====
% ?- valid. % true