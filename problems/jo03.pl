% Convergence of the sum of two series: 1: a_n, 2: a, 3: b_n, 4: b, 
% 5: c_n = a_n + b_n, 6: c = a + b (reuse the same addition for series and numbers)
b(5, 1, 3).
b(6, 2, 4).

% max: w, less than or equal: r
w(max(X, Y), X, Y). 
r(X, Z) :- w(Z, X, Y).
r(Y, Z) :- w(Z, X, Y).

% Convergence predicate: c(A, L, E, N) defined to be ∀n>=N, |A(n) - L| < E
% Since a_n and b_n converge there is a Skolem function which gives the appropriate N for every E 
c(1, 2, E, na(E)).
c(3, 4, E, nb(E)).

% It is always possible to increase N: 
c(A, L, E, K) :- c(A, L, E, N), r(N, K).

% helper predicate bl for dividing by 2
bl(half(X), X).

% Combining convergence for the same N
c(C, LC, E1, K) :- c(A, LA, E2, K), c(B, LB, E2, K), b(C, A, B), b(LC, LA, LB), bl(E2, E1).

:- c(5, 6, 7, N).
