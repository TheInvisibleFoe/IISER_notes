
#import "imports.typ": *

= Time Dependent Problems : Bloch Equations

We study a time dependent problem that can be exaclty diagonalized, using a change of frame. First, we consider the classical case of a magnetic moment in a time dependent magnetic field, and then we move on to the quantum case of a spin in a time dependent magnetic field.

== Quantum Case: Spin in a Time Dependent Magnetic Field
The Hamiltonian for a spin in a time dependent magnetic field is given by
$
  H(t) = - gamma B_0 miz - 2 gamma B_1 cos(omega t) mix 
$
We define two frequencies, the Larmor frequency $omega_0 = - gamma B_0$ and the transverse frequency $omega_1 = - gamma B_1$. The Hamiltonian can be expressed as $H(t) = omega_0 miz + 2 omega_1 cos(omega t) mix $. In this case, the Hamiltonian is time dependent, and we cannot directly diagonalize it. In the lab frame, the $vb(x)$ direction magnetic field is oscillating, and the spin is precessing about the $vb(z)$ direction. We can move to a rotating frame, where the $vb(x)$ direction magnetic field is static, and the spin is precessing about an effective magnetic field. 

To go about this, we define a unitary transformation $mU(t) = exp(- i omega t miz), mU^dagger (t) = exp(i omega t miz)$, which rotates the spin about the $vb(z)$ direction. The density matrix in the rotating frame is given by
$
  rho_R(t) = mU(t) rho(t) mU^(dagger)(t)
$
The equation of motion for the density matrix in the rotating frame is given by(the operators here are time dependent, but we have dropped the functional dependence for brevity)
$
 dot(rho_R) &= dot(mU) rho mU^(dagger) + mU dot(rho) mU^(dagger) + mU rho dot(mU^(dagger)) \
 &= - i omega miz mU rho mU^(dagger) + mU dot(rho) mU^(dagger) + i omega mU rho mU^(dagger) miz \
  &= - i omega mU miz rho mU^(dagger) + i omega mU rho miz mU^(dagger) + mU dot(rho) mU^(dagger) \
  &= - i omega [miz, rho_R] + mU dot(rho) mU^(dagger) \
  &= - i omega [miz, rho_R] - i mU [H, rho] mU^(dagger) \
  &= - i omega [miz, rho_R] - i mU [omega_0 miz + 2 omega_1 cos(omega t) mix, rho] mU^(dagger) \
  &= - i (omega_0 + omega) [miz, rho_R] - i 2 omega_1 cos(omega t) [mU mix mU^dagger, rho_R] \
$
To evaluate the term $mU mix mU^dagger$, we use the Baker-Campbell-Hausdorff formula, and some properties of the Pauli matrices, to obtain,
$
  mm(I)_+ &= mix + i miy  quad & mm(I)_- &= mix - i miy  \
  mix &= frac(1, 2)(mm(I)_+ + mm(I)_-) quad & miy &= frac(1, 2 i)(mm(I)_+ - mm(I)_-) \
$
Also note that
$
 [sigz, mm(sigma)_pm] = pm 2 mm(sigma)_pm  => [miz, mm(I)_pm] = pm mm(I)_pm
$
The Baker-Campbell-Hausdorff formula states that 
$
  e^(mm(A)) mm(B) e^(- mm(A)) = mm(B) + [mm(A), mm(B)] + frac(1, 2!)[mm(A), [mm(A), mm(B)]] + frac(1, 3!)[mm(A), [mm(A), [mm(A), mm(B)]]] + ...
$
Finally,
$
  mU mm(I)_pm mU^dagger &= e^(- i omega t miz) mm(I)_pm e^(i omega t miz) \
  &= mm(I)_pm + (-i omega t)[miz, mm(I)_pm] + frac((- i omega t)^(2), 2!)[miz, [miz, mm(I)_pm]] + frac((-i omega t)^3, 3!)[miz, [miz, [miz, mm(I)_pm]]] + ... \
  &= mm(I)_pm [1 + (- i omega t)(pm 1) + frac((- i omega t)^2, 2!)(pm 1)^2 + frac((- i omega t)^3, 3!)(pm 1)^3 + ...] \
  &= mm(I)_pm e^(mp i omega t) \
$
Thus,
$
  mU mix mU^dagger &= frac(1, 2)(mU mm(I)_+ mU^dagger + mU mm(I)_- mU^dagger) \
  &= frac(1, 2)(mm(I)_+ e^(- i omega t) + mm(I)_- e^(i omega t)) \
$
Thus, the evolution equation in the rotating frame is given by,
$
  dot(rho_R) = - i [(omega_0 + omega) [miz, rho_R] + 2 omega_1 cos(omega t) [mU mix mU^dagger, rho_R]]
$
=== The Rotating Wave Approximation
Consider the expression for $2 cos(omega t) mU mix mU^dagger$,
$
  2 cos(omega t) mU mix mU^dagger &= 2 cos(omega t) frac(1, 2)(mm(I)_+ e^(- i omega t) + mm(I)_- e^(i omega t)) \
  &= 1/2 (underbrace(mm(I)_+ + mm(I)_-, "co-rotating") + underbrace(mm(I)_+ e^(- 2 i omega t) + mm(I)_- e^(2 i omega t), "counter-rotating")) \
$
The operators $mm(I)_+ + mm(I)_-$ rotate with the magnetic field, while the operators $mm(I)_+ e^(- 2 i omega t) + mm(I)_- e^(2 i omega t)$ rotate in the opposite direction. In all experiments, the Larmor frequency is much larger than the transverse frequency, $omega_0 >> omega_1$. This approximation is called the Rotating Wave Approximation.

The physical interpretation of the RWA is that the counter-rotating terms are oscillating at a much higher frequency than the co-rotating terms, and thus average out to zero over a time scale of observation. Thus, we can ignore the counter-rotating terms.

The evolution equation is then given by,  
 Thus, the evolution equation in the rotating frame is given by,
$
  dot(rho_R) &= - i [(omega_0 + omega) [miz, rho_R] +  omega_1  [mix, rho_R]] \
  &= - i [H_R, rho_R] quad
$
where the effective Hamiltonian in the rotating frame is given by
$
  H_R = (omega_0 + omega) miz + omega_1 mix
$
We set $omega_0 = -gamma B_0$. So the resonance condition is given by $do= omega + omega_0 = 0$. 
== The Bloch Equations without Relaxation
To find the Bloch Equations wihtout relaxation, we use the evolution equation and find the time evolution of the expectation values of the spin operators. In general consider any operator $mm(A)$, 
$
  dv(expval(mm(A)),t) &= dv(tr(rho_R mm(A)),t) \
  &= tr(dv(rho_R,t) mm(A)) + cancel(tr(rho_R dv(mm(A),t))) \
  &= tr(- i [H_R, rho_R] mm(A)) \
  &= - i tr(H_R rho_R mm(A) - rho_R H_R mm(A)) \
  &= - i tr(rho_R [mm(A), H_R]) \
$
Consider the spin operators $mm(A) = (mix, miy, miz)$. Let us define $m_alpha = expval(mm(I)_alpha)$. Using this we get the equations of motion for the expectation values of the spin operators,
$
  dot(m)_x &= - i expval([mix, H_R])  \
  &= - i do expval([mix, miz]) \ 
  &= - i do expval(- i miy) = - do m_y\

  dot(m)_y &= - i expval([miy, H_R]) \
  &= - i do expval([miy, miz]) - i omega_1 expval([miy, mix]) \
  &= - i do expval(i mix) - i omega_1 expval(- i miz) \
  &= do m_x - omega_1 m_z \

  dot(m)_z &= - i expval([miz, H_R]) \
  &= - i omega_1 expval([miz, mix]) \
  &= - i omega_1 expval(i miy) = omega_1 m_y 
$

We can now solve these equations of motion. There are two immediately obvious ways to solve these equations. 
1. $ddot(m)_y = - (do^2 + omega_1^2)m_y$: We can just solve this.
2. Identify a constraint of motion, and use it to reduce the number of equations. 

We shall go with the second approach. Consider the frequency vector $vb(omega) = (omega_1, 0, do)$. These are the magnetic field directions. Then we can write the equations of motion as
$
  dot(vb(m)) = vb(omega) times vb(m)
$
This implies that the magnetic moment precesses about the frequency vector $vb(omega)$. As a result, the constraint of motion is given by $vb(omega) dot dot(vb(m)) = 0$. Let us define our initial conditions as $vb(m)(0) = (0, 0, m_0)$. 
$
  &omega_1 dot(m_x) + do dot(m_z) = 0 \
  => & omega_1 m_x + do m_z = omega_1 m_x (0) + do m_z (0) \
  => & omega_1 m_x + do m_z = do m_0
$
Taking another derivative, we get
$
  ddot(m)_z &= omega_1 (do m_x - omega_1 m_z) #<lol>\
  &= omega_1 (do frac(do (m_0 -m_z),omega_1) - omega_1 m_z) #<lol1>\
$
The solution to this with the given initial value problem is given by,

  // #rect($ m_z(t) = m_0/Omega^2 (do^2 + omega_1^2 cos(Omega t) $, numbering:none)

where $Omega = sqrt(do^2 + omega_1^2)$. 

