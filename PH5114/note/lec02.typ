#import "imports.typ": *

= Hamiltonians and Couplings 
== Zeeman Hamiltonian

The shifting of energy levels due to the presence of an external static magnetic field is called the Zeeman effect. The Hamiltonian for a spin in a static magnetic field is given by $H_0 = - arrow(mu) dot arrow(B)$. The coupling is done to the spin degree of freedom, and the magnetic moment is given by $arrow(mu) = gamma arrow(I)$, where $gamma$ is the gyromagnetic ratio, where we ignore the effect of the orbital angular momentum. A rotationally invariant system allows us to reorient the coordinate system such that the magnetic field is along the $z$-axis, giving $H_0 = - gamma B_(0) I_(z) = - hbar omega_(0) I_(z)$, where $omega_(0) = gamma B_(0)$ is the Larmor frequency and $I_z = sigma_z$.



== J-J coupling

The J-J coupling term in the Hamiltonian dictates the interaction between two spins. The general form for this coupling term is 
$
  H = 2 pi mm(vI)_1 dot upright(sans(J)) dot mm(vI)_2 = 2 pi mm(I)_alpha J_(alpha beta) mm(I)_beta
$
where $J_(alpha beta)$ is the coupling tensor, which depends on the molecular orientation. For the case of isotropic coupling, the tensor reduces to a scalar value $J$, and the Hamiltonian simplifies to that of Scalar coupling,
$
  H = 2 pi J mm(vI)_1 dot mm(vI)_2
$

 The combined Hamiltonian is, for both the systems in presence of the Zeeman term is  
 $ 
 H = - omega_(0)^((1))miz^((1)) - omega_(0)^((2))miz^((2)) + 2 pi J vb(mm(I))_(1)dot vb(mm(I))_(2) 
 $ 

== Dipolar Coupling
Consider the system of two spins, which are separated by a $vb(r)$.
#figure(
  image("assets/dipolar.png",width:30%),
  caption: [Two spins separated by a distance $vb(r)$ a static magnetic field $vb(B)_(0)$ is applied along the $z$-axis. The angle between the inter-spin vector and the magnetic field is $theta$.]
)
Similar to the classical dipole-dipole interaction, whose energy functional or Hamiltonian is 
$
  H = - (mu_0)/(4 pi |r|^(3)) (3 (vb(mu)_(1) dot vb(r))(vb(mu)_(2) dot vb(r)) - vb(mu)_(1) dot vb(mu)_(2))
$
Thsi expression ignores the three dimensional delta function term, which is only relevant for the case of point dipoles. Using the gyromagnetic ratios to relate the magnetic moment to the spin degree of freedom, we can write the quantum version of the dipolar Hamiltonian as
$
  H = underbrace((mu_0 gamma_1 gamma_2)/(4 pi |r|^(3)),hbar omega_D) (3 (mi1 dot vb(hat(r))) (mi2 dot vb(hat(r))) - mi1 dot mi2)
$

In the rotated magnetic field frame, where the $z$-axis is along the direction between the two spins, the Hamiltonian can be expressed as
$
  H = hbar omega_D mi1 dot mm(D) dot mi2 = hbar omega_D [mi1 dot mat(1,0,0;0,1,0;0,0,-2) dot mi2]
$
On transforming back to the lab frame, the Hamiltonian can be expressed as,
$
  
  H = hbar omega_D mi1 dot  mm(D_r) dot mi2 
$
where
$
  mm(D_r) = mat(delim: "(", 3 sin^(2) theta cos^(2)phi.alt – 1, 3 sin^(2)theta cos phi.alt sin phi.alt, 3 sin theta cos theta cos phi.alt ; 3 sin^(2)theta cos phi.alt sin phi.alt, 3 sin^(2)theta sin^(2)phi.alt – 1, 3 sin theta cos theta sin phi.alt ; 3 sin theta cos theta cos phi.alt, 3 sin theta cos theta sin phi.alt, 3 cos^(2)theta – 1) . 
$
where $theta$ is the angle between the inter-spin vector and the magnetic field, and $phi$ is the azimuthal angle of the inter-spin vector in the plane perpendicular to the magnetic field. 

Solving this completely @BarskiyBudker, we obtain the Hamiltonian in the dipolar alphabet $H = hat(A)+ hat(B)+hat(C)+hat(D)+hat(E)+hat(F)$ where the operators are defined as
$
 hat(A) quad &= quad mi1_z mi2_z (3 cos^(2) theta – 1) \ 
 
 hat(B) quad &= quad (mi1_+ mi2_- + mi1_- mi2_+) dot  frac((1 – 3 cos^(2)theta), 4)\ 

 hat(C) quad &= quad (mi1_+ mi2_z + mi1_z mi2_+) ( 3/4 sin 2 theta) e^(- i phi.alt)\ 

 hat(D) quad &= quad (mi1_z mi2_- + mi1_- mi2_z) ( 3/4 sin 2 theta) e^(+ i phi.alt)\ 

 hat(E) quad &= quad mi1_+ mi2_+ ( 3/4 sin^(2)theta) e^(- 2 i phi.alt) \ 

 hat(F) quad &= quad mi1_- mi2_- ( 3/4 sin^(2)theta) e^(+ 2 i phi.alt) .
$

 
== Heisenberg Exchange

The Heisenberg exchange interaction is a quantum mechanical effect that arises due to the overlap of electron wavefunctions in adjacent atoms or ions. The heisenberg exchange is modelled as,
$
  H = - J mi1 dot mi2
$
A positive value of $J$ corresponds to a ferromagnetic interaction, while a negative value corresponds to an antiferromagnetic interaction. 

A special case of the Heisenberg exchange is the X-Y model, which is given by
$
  H = - J (mi1_x mi2_x + mi1_y mi2_y)
$

== General Qubit Dynamics
 General Qubit Dynamics are governed by $H = delta omega I_(z) + omega_(1) I_(x)$.
 
== The Spin Boson Model

The spin Boson Model is a model in open quantum systems, which describes the interaction of a two-level system (qubit) with a bath of harmonic oscillators. The Hamiltonian for the spin-boson model is given by:
$
  H = H_"sys" ot II + II ot H_"bath" + H_"int"
$

where $H_"sys"$ is the Hamiltonian of the two-level system, $H_"bath"$ is the Hamiltonian of the bath of harmonic oscillators, and $H_"int"$
   The Spin Boson Model is given by: $ H = delta omega I_(z) + omega_(1) I_(x) + I_(z)sum_(k] x_(k} + sum_(k] hbar omega_(k)(a_{k}^(†} a_{k} + 1/2} $