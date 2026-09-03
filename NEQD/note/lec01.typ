#import "imports.typ": *


= Spin 1/2 Particles and the $S U(2)$ Group 
 These spins must be described by a two-component system: 
 $
  vb(psi) = mat(delim: "(", psi_(p) ; psi_(L)) 
  $
  The generators of the $S U(2)$ group are the Pauli matrices: 
  $ 
  sigx = mat(delim: "(", 0, 1 ; 1, 0), quad sigy = mat(delim: "(", 0, - i ; i, 0), quad sigz = mat(delim: "(", 1, 0 ; 0, - 1) $ 
  These Pauli matrices satisfy the following properties:

  + $sigi^(dagger)= sigi$
  + $"Tr"(sigi) = 0$
  + $det(sigi) = - 1$
  + $sigi^(2) = II$
  + $[sigi, sigj] = 2 i epsilon.alt_(i j k)sigma_(k)$
  + ${sigi, sigj} = 2 delta_(i j) II$
  + $sigi sigj = delta_(i j)II + i epsilon.alt_(i j k)sigma_(k)$
 The product of two Pauli vectors simplifies to the fundamental identity: 
 $ (vb(a) dot vb(sigma))(vb(b) dot vb(sigma)) = (vb(a) dot vb(b)) II + i(vb(a) times vb(b))dot vb(sigma) $

= Unitary Evolution and Rotations 

All unitary evolution operators take the general form $mU = II - frac(i, hbar) upright(sans(L)) Delta theta$, where $L$ is the Hermitian generator. The Unitary condition $mU mU^(dagger) = II$ requires $L$ to be Hermitian. For most purposes throughout this course, we will set $hbar = 1$. The finite time evolution operator can be found by applying the infinitesimal operator $N$ times and taking the limit $N to oo$,
$
 mU(t) = lim_(N to oo)(II - i mL t/N)^(N) = exp(- i mm(L) t)
$
An infinitesimal rotation of angle $Delta theta$ about an axis $hat(n)$is defined as 
 $ mm(R)_(hat(n))(delta theta) = II - i/2 vb(J) dot hat(n) delta theta $ 
where $vb(J)$ is the generator, which is the angular momentum operator. The finite rotation operator is then 
 $ mm(R)_(hat(n))(theta) = lim_(N to oo)(II - i/2 vb(J) dot hat(n) theta/N)^(N) = exp(- i/2 vb(J) dot hat(n) theta) $

For $"SU"(2)$, the generators are 
$ 
sx := frac(hbar, 2)sigx quad sy :=  frac(hbar, 2)sigy quad sz:= frac(hbar, 2)sigz 
$
 
  For finite rotations, the operator is: $ R(theta) = lim_(N -> infinity)(II - i/2 vb(sigma) dot hat(n) theta/N)^(N) = exp(- i/2 vb(sigma) dot hat(n) theta) $ 
  This expands to the very useful relation 
  $ R(theta) = cos(theta/2) II - i(vb(sigma) dot hat(n))sin(theta/2) $
   A full $2 pi$ rotation gives $R_(hat(n))(2 pi) = - 1$, meaning the system does not return to its original state: $R_(hat(n))(2 pi)| psi chevron.r = - | psi chevron.r$.

 In the Bloch Sphere representation, coordinates are defined by $M_(alpha)= chevron.l psi | sigma_(alpha)| psi chevron.r$. Applying rotation to an up-spin state yields: $ R_(hat(n))(theta)| arrow.t chevron.r = cos(theta/2) | arrow.t chevron.r + e^(i phi.alt)sin(theta/2) | arrow.b chevron.r $

= Angular Momentum Commutation Relations 
Classical angular momentum is $arrow(L) = arrow(r) times arrow(p)$. The fundamental commutation relations are $[x_(i), x_(j)] = 0$, $[p_(i), p_(j)] = 0$, and $[x_(i), p_(j)] = i hbar delta_(i j)$. The orbital components are $L_(x) = y p_(z) - z p_(y)$, $L_(y) = z p_(x) - x p_(z)$, and $L_(z) = x p_(y) - y p_(x)$. Evaluating $[L_(x), L_(y)]$ gives $i hbar L_(z)$. The fundamental commutation relation for angular momentum is postulated to hold for $S U(2)$: $ [J_(i), J_(j)] = i hbar epsilon.alt_(i j k)J_(k) $ Total angular momentum squared is $J^(2) = J_(x)^(2) + J_(y)^(2) + J_(z)^(2)$. Since $[J^(2), J_(i)] = 0$, they share a common eigenbasis, traditionally chosen as $J^(2)$ and $J_(z)$: $ J^(2)| lambda,m chevron.r = hbar^(2)lambda | lambda,m chevron.r quad #text[and] quad J_(z)| lambda,m chevron.r = hbar m | lambda,m chevron.r $"

== Raising and Lowering Operators 
The ladder operators are $J_(plus.minus)= J_(x) plus.minus i J_(y)$. Their commutators are $[J_(z), J_(plus.minus)] = plus.minus hbar J_(plus.minus)$ and $[J_(+), J_(-)] = 2 hbar J_(z)$. The ladder structure yields $J_(z) J_(+)| lambda,m chevron.r =(m + 1) hbar J_(+)| lambda,m chevron.r$, thus $J_(plus.minus)| lambda,m chevron.r = C_(plus.minus)| lambda,m plus.minus 1 chevron.r$. Due to norm properties, $m$ is bounded such that $m^(2) <= lambda$. The maximum value $m '$ satisfies $J_(+)| lambda,m 'chevron.r = 0$, yielding $lambda = m '(m '+ 1)$. The minimum value satisfies $m '' = - m '$. The final normalized action is: $ J_(plus.minus)| j,m chevron.r = hbar sqrt(j(j + 1)- m(m plus.minus 1))| j,m plus.minus 1 chevron.r $

== Hamiltonians and Couplings 
The Zeeman Hamiltonian is $H_(0) = - hbar omega_(0) I_(z)$. Scalar (Fermi) coupling is $H = 2 pi J arrow(I)_(1)dot arrow(I)_(2)$. The combined Hamiltonian is: $ H = - omega_(0)^((1))I_(z)^((1)) - omega_(0)^((2))I_(z)^((2)) + 2 pi J arrow(I)_(1)dot arrow(I)_(2) $ Weak coupling occurs when $J lt.double | omega_(0)^((1)) - omega_(0)^((2))|$; strong coupling occurs otherwise.

 The Dipolar Coupling Hamiltonian is $H = 3 frac((arrow(mu)_(1)dot arrow(r))(arrow(mu)_(2)dot arrow(r)), r^(5)) - frac(arrow(mu)_(1)dot arrow(mu)_(2), r^(3))$. In matrix form with Euler rotations $R$, it transforms as $H = arrow(I)_(1) dot R D R^(- 1) dot arrow(I)_(2)$. Using the dipolar alphabet ($H = A + B + C + D + E + F$), the secular terms are: $ A = frac(omega_(D), 2)(3 cos^(2)beta - 1)I_(z)^((1))I_(z)^((2)) $ $ B = frac(omega_(D), 2)(3 cos^(2)beta - 1)(I_(+)^((1))I_(-)^((2)) + I_(-)^((1))I_(+)^((2))) $ Heisenberg exchange is modelled as $lambda arrow(I)_(1)dot arrow(I)_(2)$, while the X-Y Model is $I_(x)^((1))I_(x)^((2)) + I_(y)^((1))I_(y)^((2))$. General Qubit Dynamics are governed by $H = delta omega I_(z) + omega_(1) I_(x)$.  The Spin Boson Model is given by: $ H = delta omega I_(z) + omega_(1) I_(x) + I_(z)sum_(k] x_(k} + sum_(k] hbar omega_(k)(a_{k}^(†} a_{k} + 1/2} $
