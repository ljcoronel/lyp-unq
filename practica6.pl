padre(juan, carlos).
padre(juan, luis).
padre(carlos, daniel).
padre(carlos, diego).
padre(luis, pablo).
padre(luis, manuel).
padre(luis, ramiro).
abuelo(X, Y) :- padre(X, Z), padre(Z, Y).
hijo(X, Y) :- padre(Y, X).
hermano(X, Y) :- padre(Z, X), padre(Z, Y), X \== Y.
descendiente(X, Y) :- hijo(X, Y).
descendiente(X, Z) :- hijo(X, Y), descendiente(Y, Z).
ancestro(X, Y) :- descendiente(Y, X).

vecino(X, Y, [X|[Y|_]]).
vecino(X, Y, [_|Ls]) :- vecino(X, Y, Ls).

natural(0).
natural(suc(X)) :- natural(X).

menorOIgual(X, X) :- natural(X).
menorOIgual(X, suc(Y)) :- menorOIgual(X, Y).

% concatenar(?L1, ?L2, ?L3)
concatenar([], L, L).
concatenar([X|L1], L2, [X|L3]) :- concatenar(L1, L2, L3).

% last_(?L, ?U)
last_([U], U).
last_([_|L], U) :- last_(L, U).

% reverse_(+L1, -L2)
reverse_([], []).
reverse_([X|L1], L2) :- reverse_(L1, L3), append(L3, [X], L2).

% maxlista(+L, -M)
maxlista([M], M).
maxlista([X|L], M1) :- maxlista(L, M2), M1 is max(X, M2).

% minlista(+L, -M)
minlista([M], M).
minlista([X|L], M1) :- minlista(L, M2), M1 is min(X, M2).

% prefijo(?P, +L)
prefijo([], _).
prefijo([X|P], [X|L]) :- prefijo(P, L).

% sufijo(?S, +L)
sufijo(Xs, Xs).
sufijo(Xs, [_|Ys]) :- sufijo(Xs, Ys).

% sublista(?S, +L) esta diferente
sublista(S, L) :- append(_, S1, L), append(S, _, S1).

% pertenece(?X, +L)
pertenece(X, [X|_]).
pertenece(X, [_|L]) :- pertenece(X, L).

% aplanar(+Xs, -Ys)
aplanar([], []).
aplanar([X|Xs], Ys) :- is_list(X), !, append(Ws, Zs, Ys), aplanar(X, Ws), aplanar(Xs, Zs).
aplanar([X|Xs], [X|Ys]) :- aplanar(Xs, Ys).

% palindromo(+L, -L1)
palindromo(L, L1) :- reverse(L, R), append(L, R, L1).

% doble(?L, ?L1)
doble([], []).
doble([X|L], [X,X|L1]) :- doble(L, L1).

% iesimo(?I, +L, -X)
iesimo(1, [X|_], X).
iesimo(I, [_|L], X) :- iesimo(I1, L, X), I is I1+1.

% desde(+X, ?Y)
desde(X, X).
desde(X, Y) :- nonvar(Y), !, Y >= X.
desde(X, Y) :- N is X+1, desde(N, Y).

% interseccion(+L1, +L2, -L3)
interseccion([], _, []) :- !.
interseccion(_, [], []) :- !.
interseccion([X|L1], L2, [X|L3]) :- member(X, L2), !, interseccion(L1, L2, L3), !.
interseccion([_|L1], L2, L3) :- interseccion(L1, L2, L3), !.
interseccion(L1, [X|L2], [X|L3]) :- member(X, L1), !, interseccion(L1, L2, L3), !.
interseccion(L1, [_|L2], L3) :- interseccion(L1, L2, L3), !.

interseccion_(L1, L2, L3) :- interseccion_aux(L1, L2, [], L3).

interseccion_aux([], _, _, []).
interseccion_aux([X|Xs], L2, Vistos, L3) :- member(X, L2), \+ member(X, Vistos), !, L3 = [X|Resto], interseccion_aux(Xs, L2, [X|Vistos], Resto).
interseccion_aux([_|Xs], L2, Vistos, L3) :- interseccion_aux(Xs, L2, Vistos, L3).

% split_(+N, +L, -L1, -L2)
split_(0, L, _, L) :- !.
split_(N, [X|L], [X|L1], L2) :- N>0, N1 is N-1, split_(N1, L, L1, L2).

% borrar(+ListaOriginal, +X, -ListaSinXs)
borrar([], _, []).
borrar([X|L1], X, L2) :- borrar(L1, X, L2).
borrar([Y|L1], X, [Y|L2]) :- X\==Y, borrar(L1, X, L2).

% sacarDuplicados(+L1, -L2)
sacarDuplicados([], []).
sacarDuplicados([X|L1], [X|L2]) :- \+member(X, L1), !, sacarDuplicados(L1, L2).
sacarDuplicados([_|L1], L2) :- sacarDuplicados(L1, L2).

% reparto(+L, +N, -LListas)
reparto(L, 1, [L]).
reparto(L, N, [L1|LListas]) :- N>1, N1 is N-1, append(L1, L2, L), reparto(L2, N1, LListas).

% repartoSinVacias(+L, -LListas)
repartoSinVacias([], []).
repartoSinVacias(L, [L1|LListas]) :- append(L1, L2, L), L1 = [_|_], repartoSinVacias(L2, LListas).

% intercalar(+L1, +L2, -L3)
intercalar([], L, L).
intercalar(L, [], L).
intercalar([X|L1], [Y|L2], [X,Y|L3]) :- intercalar(L1, L2, L3).

% elementosTomadosEnOrden(+L, +N, -Elementos)
elementosTomadosEnOrden([], _, []) :- !.
elementosTomadosEnOrden(_, 0, []) :- !.
elementosTomadosEnOrden([X|L], N, [X|Elementos]) :- N>0, N1 is N-1, elementosTomadosEnOrden(L, N1, Elementos).

% vacio(+AB)
vacio(nil).

% raiz(+AB, -V)
raiz(bin(_, V, _), V).

% altura(+AB, -N)
altura(nil, 0).
altura(bin(AI, _, AD), N) :- altura(AI, N1), altura(AD, N2), N1>=N2, !, N is N1+1.
altura(bin(AI, _, AD), N) :- altura(AI, N1), altura(AD, N2), N2>N1, !, N is N2+1.

% cantidadDeNodos(+AB, -N)
cantidadDeNodos(nil, 0).
cantidadDeNodos(bin(AI, _, AD), N) :- cantidadDeNodos(AI, N1), cantidadDeNodos(AD, N2), N is N1+N2+1.

% espejo(+AB, -AB)
espejo(nil, nil).
espejo(bin(AI1, V, AD1), bin(AD2, V, AI2)) :- espejo(AI1, AI2), espejo(AD1, AD2).

% inorder(+AB, -Lista)
inorder(nil, []).
inorder(bin(AI, X, AD), Lista) :- inorder(AI, Lista1), inorder(AD, Lista2), append(Lista1, [X|Lista2], Lista).

% arbolConInorder(+Lista, -AB)
arbolConInorder([], nil).
arbolConInorder(Lista, bin(AI, X, AD)) :- append(Lista1, [X|Lista2], Lista), arbolConInorder(Lista1, AI), arbolConInorder(Lista2, AD).

% coprimos(-X, -Y)
coprimos(X, Y) :- between(1, inf, X), between(1, X, Y), 1 is gcd(X, Y).

% cuadradoSemiLatino(+N, -XS)
cuadradoSemiLatino(N, Xss) :- length(Xss, N), filaSemiLatina(Xss, N), between(0, inf, M), matrizSuma(Xss, M).

filaSemiLatina([], _).
filaSemiLatina([Xs|Xss], N) :- length(Xs, N), filaSemiLatina(Xss, N).

matrizSuma([], _).
matrizSuma([Xs|Xss], N) :- filaSuma(Xs, N), matrizSuma(Xss, N).

filaSuma([], 0).
filaSuma([X|Xs], N) :- valorElem(X, N, M), N1 is N - M, filaSuma(Xs, N1).

valorElem(X, N, M) :- between(0, N, M), X is M.

% esTriangulo(+T)
esTriangulo(tri(A, B, C)) :- esCompatible(A, B, C), esCompatible(B, A, C), esCompatible(C, A, B).

% esCompatible(?A, +B, +C)
esCompatible(A, B, C) :- A > 0, A < B + C, A > abs(B - C).

% perimetro(?T, ?P)
perimetro(T, P) :- nonvar(T), nonvar(P), !, T = tri(A, B, C), esTriangulo(T), P =:= A + B + C.
perimetro(T, P) :- nonvar(T), !, T = tri(A, B, C), esTriangulo(T), P is A + B + C.
perimetro(T, P) :- nonvar(P), !, integer(P), P >= 3, generarTriangulo(P, T).
perimetro(T, P) :- perimetroDesde(3, T, P).

generarTriangulo(P, tri(A, B, C)) :- MaxA is P - 2, between(1, MaxA, A), MaxB is P - A - 1, between(1, MaxB, B), C is P - A - B, esTriangulo(tri(A, B, C)).

perimetroDesde(N, T, P) :- generarTriangulo(N, T), P = N.
perimetroDesde(N, T, P) :- N1 is N + 1, perimetroDesde(N1, T, P).

% triangulo(-T)
triangulo(tri(A, B, C)) :- between(0, inf, A), between(0, A, B), between(0, B, C), esTriangulo(tri(A, B, C)).

% diferenciaSimetrica(+Lista1, +Lista2, -Lista3)
diferenciaSimetrica([], L, L) :- !.
diferenciaSimetrica(L, [], L) :- !.
diferenciaSimetrica([X|L1], L2, [X|L3]) :- \+member(X, L2), !, diferenciaSimetrica(L1, L2, L3), !.
diferenciaSimetrica([X|L1], L2, L3) :- select(X, L2, L4), diferenciaSimetrica(L1, L4, L3), !.
diferenciaSimetrica(L1, [X|L2], [X|L3]) :- \+member(X, L1), !, diferenciaSimetrica(L1, L2, L3), !.
diferenciaSimetrica(L1, [X|L2], L3) :- select(X, L1, L4), diferenciaSimetrica(L4, L2, L3), !.
diferenciaSimetrica([X|L1], [X|L2], L3) :- diferenciaSimetrica(L1, L2, L3), !.

% corteMasParejo(+L, -L1, -L2)
corteMasParejo(L, L1, L2) :- append(L1, L2, L), diferencia(L1, L2, D1), \+ (append(L3, L4, L), diferencia(L3, L4, D2), D2 < D1).

diferencia(L1, L2, D) :- sum_list(L1, S1), sum_list(L2, S2), D is abs(S1 - S2).

% arbol(-A)
arbol(nil).
arbol(bin(AI, _, AD)) :- arbol(AI), arbol(AD).

% nodosEn(?A, +L)
nodosEn(nil, _).
nodosEn(bin(AI, V, AD), L) :- member(V, L), nodosEn(AI, L), nodosEn(AD, L).

% HACER
% sinRepEn(-A, +L)
sinRepEn(A, L) :- sinRepEnAux(A, L, _).

sinRepEnAux(nil, Disp, Disp).
sinRepEnAux(bin(AI, V, AD), Disp, Resto) :- select(V, Disp, Disp1), sinRepEnAux(AI, Disp1, Disp2), sinRepEnAux(AD, Disp2, Resto).

% pop visto en clase
% ht(X, Xs, [X|Xs]).