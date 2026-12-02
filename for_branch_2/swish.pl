left_of(A, B, [B, A, _, _]).
left_of(A, B, [_, B, A, _]).
left_of(A, B, [_, _, B, A]).
left_of(A, B, [A, _, _, B]).

right_of(A, B, Table) :-
    left_of(B, A, Table).

opposite(A, B, [A, _, B, _]).
opposite(A, B, [_, A, _, B]).
opposite(A, B, [B, _, A, _]).
opposite(A, B, [_, B, _, A]).

solve(Table) :-
    Table = [person(volk, fauna), _, _, _],
    
    member(person(nif, _), Table),
    member(person(naf, _), Table),
    member(person(nuf, NufStamps), Table),
    
    member(person(_, flora), Table),
    member(person(_, sport), Table),
    member(person(_, kosmos), Table),
    
    left_of(person(volk, _), person(naf, _), Table),
    
    right_of(person(nif, _), person(_, kosmos), Table),
    
    opposite(person(nuf, _), person(naf, _), Table),
    NufStamps \= sport.