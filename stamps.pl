% Филателисты: Серый Волк, Ниф-Ниф, Наф-Наф и Нуф-Нуф.
%
% Места за столом нумеруются 0..3 по часовой стрелке (вид сверху).
% Сосед слева от человека на месте R сидит на месте (R+1) mod 4,
% сосед справа - на месте (R-1) mod 4, напротив - на месте (R+2) mod 4.
%
% Запуск:  swipl -s stamps.pl -g main -t halt
%     или  ?- solve(S).   /   ?- all_solutions(L).

theme(flora).
theme(sport).
theme(space).
theme(fauna).

% left_of(A, B): место A находится слева от места B
left_of(A, B)  :- A is (B + 1) mod 4.
% opposite(A, B): места A и B друг напротив друга
opposite(A, B) :- A is (B + 2) mod 4.

% Решение: список person(Имя, Место, Тема).
% Место Нафа фиксируем (0), чтобы не получать одно и то же
% расположение, повёрнутое вокруг стола.
solve([person(wolf, PW, fauna),
       person(nif,  PNi, TNi),
       person(naf,  0,   TNa),
       person(nuf,  PNu, TNu)]) :-
    permutation([1, 2, 3], [PW, PNi, PNu]),
    permutation([flora, sport, space], [TNi, TNa, TNu]),
    People = [person(wolf, PW, fauna), person(nif, PNi, TNi),
              person(naf, 0, TNa),     person(nuf, PNu, TNu)],
    % 1. Волк сидит слева от Нафа
    left_of(PW, 0),
    % 2. Ниф сидит справа от того, кто собирает космос
    member(person(_, PSpace, space), People),
    left_of(PSpace, PNi),
    % 3. Нуф сидит напротив Нафа и не собирает спорт
    opposite(PNu, 0),
    TNu \== sport.

% Все различные распределения тем (без учёта мест)
all_solutions(L) :-
    setof([wolf-fauna, nif-TNi, naf-TNa, nuf-TNu],
          P^(solve(P),
             member(person(nif, _, TNi), P),
             member(person(naf, _, TNa), P),
             member(person(nuf, _, TNu), P)),
          L).

main :-
    all_solutions(L),
    length(L, N),
    ( N =:= 1 -> writeln('Да, можно определить однозначно:')
               ;  writeln('Нельзя определить однозначно, вариантов:'), writeln(N) ),
    forall(member(S, L),
           forall(member(Who-Theme, S), format("  ~w: ~w~n", [Who, Theme]))).
