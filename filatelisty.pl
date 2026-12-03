% Серый Волк и три поросёнка — филателисты за круглым столом.
% Места 0..3 по кругу. "Слева" = следующее место по кругу, "справа" = предыдущее
% (при зеркальном выборе направления ответ тот же).

solve(Sol) :-
    Sol = [p(wolf, TW, SW), p(nif, TI, SI), p(naf, TA, SA), p(nuf, TU, SU)],
    TW = fauna,                                   % Волк собирает фауну
    permutation([flora, sport, space], [TI, TA, TU]),
    SA = 0,                                       % фиксируем Нафа (убираем повороты стола)
    permutation([1, 2, 3], [SW, SI, SU]),
    SW =:= (SA + 1) mod 4,                        % 1) Волк слева от Нафа
    SU =:= (SA + 2) mod 4,                        % 3) Нуф напротив Нафа
    TU \== sport,                                 %    и не собирает спорт
    member(p(_, space, SK), Sol),                 % 2) Ниф справа от «космонавта»
    SI =:= (SK - 1) mod 4.

main :-
    findall(S, solve(S), All),
    length(All, N),
    format("Решений: ~w~n", [N]),
    forall(member(S, All),
           forall(member(p(Who, Theme, Seat), S),
                  format("~w собирает ~w (место ~w)~n", [Who, Theme, Seat]))).
