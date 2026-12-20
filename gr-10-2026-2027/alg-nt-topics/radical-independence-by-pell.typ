#import "../header.typ": *

#problem[
  *Pell's equation.*

  Let $x, y in NN$ satisfy $x^2 - d y^2 = 1$, and put $u = x + y sqrt(d)$.

  + Prove that for every $k in NN$ there exist $X, Y in NN$ such that
    $
      u^k = X + Y sqrt(d), quad
      u^(-k) = X - Y sqrt(d).
    $
  + Prove that for every $T > 1$ there exists $k in NN$ such that
    $
      T <= u^k < u T.
    $
]

#problem[
  *Sign combinations.*

  Let $P = p_1 p_2 dots p_m$, where the $p_i$ are distinct primes.
  For every $epsilon in {-1, 1}^m$ and $d ∣ P$, define
  $
    epsilon(d) = product_(p_i ∣ d) epsilon_i.
  $

  Prove that:

  + If $epsilon != (1, dots, 1)$, exactly $2^(m-1)$ divisors $d ∣ P$
    satisfy $epsilon(d) = -1$.
  + For any divisors $d, e ∣ P$,
    $
      1/2^m sum_epsilon epsilon(d) epsilon(e) =
      cases(1 & "if" d = e, 0 & "if" d != e).
    $
]

#problem[
  *Averaging over signs.*

  Let $f in ZZ[x_1, dots, x_m]$. Prove that
  $
    1/2^m sum_epsilon
    f(epsilon_1 sqrt(p_1), dots, epsilon_m sqrt(p_m)) in ZZ.
  $
]

#problem[
  *Constructing small products.*

  Prove that there exists a constant $C > 1$ such that for every $T > 1$
  and every divisor $d > 1$ of $P$, there exist positive integers
  $X_d, Y_d$ satisfying
  $
    X_d^2 - d Y_d^2 = 1, quad
    T <= X_d + Y_d sqrt(d) < C T.
  $

  For each sign combination $epsilon$, define
  $
    W_epsilon =
    product_(d ∣ P, d > 1)
    (X_d + epsilon(d) Y_d sqrt(d)).
  $

  Prove that $W_epsilon > 0$ and that, whenever
  $epsilon != (1, dots, 1)$,
  $
    W_epsilon <= C^(2^(m-1)-1)/T.
  $
]

#problem[
  *Constructing an integer.*

  Let $c_d in ZZ$, $d ∣ P$, be not all zero. Define
  $
    F_epsilon = sum_(d ∣ P) c_d epsilon(d) sqrt(d).
  $

  + Prove that
    $
      1/2^m sum_epsilon F_epsilon^2 =
      sum_(d ∣ P) c_d^2 d.
    $
  + Prove that
    $
      N_T = 1/2^m sum_epsilon W_epsilon F_epsilon^2
    $
    is a positive integer.
]

#problem[
  *Linear independence.*

  Suppose that
  $
    sum_(d ∣ P) c_d sqrt(d) = 0.
  $

  Using the previous exercises, prove that
  $
    lim_(T -> infinity) N_T = 0.
  $

  Deduce a contradiction.
]

#problem[
  *Original problem.*

  Let $a_1, dots, a_n in ZZ$ be not all zero, and let
  $b_1, dots, b_n > 1$ be pairwise distinct squarefree integers.

  Prove that
  $
    a_1 sqrt(b_1) + dots + a_n sqrt(b_n) ∉ QQ.
  $
]