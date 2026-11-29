#import "nf_template.typ": *

#let bf(x) = math.bold(x)
#let ReLU = math.op("ReLU")

#nf_paper(
  short_title: [Equibiaxial fatigue and dual-network PINN modeling in a 170 GHz collector],
  title: [Equibiaxial thermomechanical low-cycle fatigue and dual-network physics-informed neural operator modeling for a 170 GHz/1 MW swept gyrotron depressed collector],
  abstract: [
    Dynamic axial magnetic sweeping can flatten time-averaged electron-beam heat fluxes below $450" W cm"^(-2)$ on a 170 GHz / 1 MW continuous-wave (CW) gyrotron single-stage depressed collector, yet time-averaged thermal compliance alone obscures severe sub-second thermomechanical cycling at sweep turnaround zones. Here we formulate a coupled thermal, equibiaxial elastoplastic, and dual-network physics-informed neural operator framework across $0.25$--$2.5" MW"$ output power, $1$--$150" Hz"$ sweep frequency, and $5$--$65" m s"^(-1)$ coolant velocity using Gnielinski forced convection ($D_h = 8" mm"$), temperature-dependent oxygen-free high-conductivity (OFHC) copper softening, ASTM E1049 periodic rainflow counting, and a displacement-controlled equibiaxial Masing--Coffin--Manson--Miner formulation. Under Eddy-Current Pre-Compensated Flux-Inverse Dwell-Equalized (EC-FIDE) sweeping ($I_"pk" <= 35" A"$ at $5" Hz"$), instantaneous foot-point heat spikes reach $4500$--$5800" W cm"^(-2)$ ($10300" W cm"^(-2)$ at $2" MW"$), driving peak wall temperatures $T_(s,"max") = 293$--$307 degree"C"$ ($471 degree"C"$ in the three-coil C1--C3 fault mode at $2" Hz"$), peak-to-peak thermal ripples $Delta T_"pp" = 141$--$156" K"$ ($301" K"$ in Case 2), and crack-initiation lives $N_p = 3.60$--$4.98$ pulses ($1.87$ in Case 2) for $800" s"$ CW pulses---still 3--4× longer than sinusoidal or triangular sweeping ($1.13$--$1.44$ pulses). Increasing sweep frequency up to $20" Hz"$ lowers $Delta T_"pp"$ as $f^(-0.47)$ and minimizes $T_(s,"max")$ at $252 degree"C"$ ($N_p prop f^(0.24) = 7.12$), above which eddy distortion elevates $q_"max"$; conversely, raising coolant velocity from $5$ to $55" m s"^(-1)$ cools mean wall temperatures by $101" K"$ without reducing $Delta T_"pp"$. To accelerate multi-parameter design, we construct a label-free thermal-kernel operator PINN (Network A, hard-constrained semi-infinite ansatz, $<0.24" K"$ surface accuracy vs. exact harmonic solutions and $33.9" K"$ conservative edge bias vs. 2-D finite-volume axial conduction) coupled to a physics-regularized fatigue PINN (Network B, $R^2 = 0.9944$ on $log_(10) N_p$, extrapolation RMSE $0.060$ decades). Systematic fixed-seed ablations (24 + 24 + 10 models) demonstrate that physics losses act primarily as consistency regularizers rather than accuracy enhancers on noiseless data, slashing Coffin--Manson residuals 16× ($0.046$ vs. $0.730$) and Miner-bound violations 9× ($3.1\%$ vs. $28.4\%$) relative to pure-data ANNs. Saltelli Sobol indices ($S_1 (P) = 0.73$, $S_1 (f) = 0.16$, $S_1 (v) = 0.0005$) and exact Shapley attribution expose a $P times f$ interaction sign reversal at the Basquin--Coffin transition ($N_t approx 3.9 times 10^4$), validation recalibration ($k = 2.02$) restores $94.9\%$ ensemble uncertainty coverage, and pump-power optimization identifies $v_"rec" = 16$--$19" m s"^(-1)$ ($3$--$5\%$ pump power) with thermal ceilings $P_"max" (T <= 300 degree"C") = 1.03$--$1.09" MW"$ ($0.635" MW"$ in Case 2).
  ],
  keywords: (
    "gyrotron depressed collector",
    "thermomechanical low-cycle fatigue",
    "equibiaxial Masing plasticity",
    "physics-informed neural network",
    "thermal operator learning",
    "Sobol and Shapley sensitivity",
    "uncertainty calibration",
  ),
)[

= Introduction

Single-stage depressed collectors (SDCs) in continuous-wave (CW) 170 GHz, 1 MW fusion electron cyclotron resonance heating (ECRH) gyrotrons must safely absorb roughly $1" MW"$ of spent electron-beam power across long $800" s"$ ITER-class pulses [1--3]. While companion electromagnetic and particle-transport optimization via Eddy-Current Pre-Compensated Flux-Inverse Dwell-Equalized (EC-FIDE) sweeping with Iterative Learning Control (ILC) successfully cuts 1 MW time-averaged 2-D wall heat fluxes from $3196" W cm"^(-2)$ (unswept) and $734$--$859" W cm"^(-2)$ (triangular/sinusoidal sweeping) to $286.5$--$318.3" W cm"^(-2)$ across all five-coil and fault-tolerant subsets [4--6], satisfying a steady time-averaged limit ($q_"max" <= 450" W cm"^(-2)$) does not guarantee structural longevity. Because the swept beam concentrates its instantaneous footprint onto a narrow axial band at any instant $t$, the copper inner surface experiences brief local heat-flux spikes of $q_"inst" approx 4500$--$5800" W cm"^(-2)$ at $1" MW"$ (and $>10000" W cm"^(-2)$ at $2" MW"$) twice per sweep period, inducing high-amplitude thermal strain cycles superimposed onto an $800" s"$ startup--shutdown macro-pulse [7, 8].

Assessing and optimizing collector structural life across operating powers ($0.25$--$2.5" MW"$), sweep frequencies ($1$--$150" Hz"$), and water-cooling velocities ($5$--$65" m s"^(-1)$) confronts three coupled physical and computational challenges:
+ _Steady cooling metrics vs. cyclic turnaround fatigue._ Sweeping shifts the failure mode from steady wall melting to low-cycle thermal fatigue (LCF) at the sweep turnaround endpoints ($z approx 175$ and $580" mm"$), where local dwell peaks and bidirectional double-passing amplify surface temperature ripple $Delta T_"pp"$ [7, 9]. Increasing coolant velocity lowers the time-mean surface temperature $T_"mean"$, whereas $Delta T_"pp"$ is governed by high-frequency copper thermal impedance $Z(f) prop f^(-1/2)$ and remains nearly invariant to convective cooling [8, 10]. Conversely, pushing sweep frequency higher faces quadratic eddy-current copper loss ($P_"ed" prop f^2$) and amplifier current clipping ($I_"pk" <= 35" A"$ above $5" Hz"$).
+ _Load-controlled Neuber over-prediction vs. strain-controlled equibiaxial Masing mechanics._ Inside a thin-walled ($d / R_w = 0.057$) water-cooled cylinder whose global bending and axial expansion are restrained by the surrounding cold shell, surface thermal cycling is displacement-controlled and equibiaxial ($sigma_theta = sigma_z$, $sigma_r = 0$) [11--13]. Applying conventional notch-type Neuber rules ($Delta sigma thin Delta epsilon = (Delta sigma_e)^2 / E$) overestimates plastic strain ranges by more than a factor of two at $Delta T_"eff" > 250" K"$, while closed-form semi-infinite flash formulas neglect inter-pass thermal accumulation and turnaround double peaks, systematically overpredicting fatigue life by 2--3× [14]. Furthermore, spanning $0.25$ to $2.0" MW"$ crosses the elastic--plastic transition ($N_t approx 3.9 times 10^4$ cycles) of annealed oxygen-free high-conductivity (OFHC) copper, inverting how coolant velocity and sweep frequency trade off against fatigue life.
+ _Operator-level surrogate modeling: accuracy, physics consistency, and uncertainty traps._ Physics-informed neural networks (PINNs) [15--17] promise rapid parametric optimization and global sensitivity analysis (Sobol indices, Shapley attribution) without running thousands of harmonic heat-transfer and rainflow fatigue loops. Yet uncritical surrogate deployment harbors two widely overlooked pitfalls: (i) on clean deterministic simulation datasets, physics regularization often trades slight training fit for physical law enforcement rather than beating purely data-driven artificial neural networks (ANNs) in raw RMSE, necessitating rigorous multi-seed ablation [18, 19]; and (ii) small deep ensembles under-disperse epistemic uncertainty while surrogate gradient noise along insensitive variables (such as coolant velocity) can trick optimizers into selecting unphysical operating points unless constrained by calibrated uncertainty and numerical verification [20, 21].

To define clear scientific novelty beyond the electromagnetic and secondary-electron synthesis in our companion work [4] and earlier collector stress studies [7, 8, 11, 22], we make an explicit *originality and scope declaration*: (i) we derive and solve a closed-form periodic harmonic slab solver cross-checked against 2-D axisymmetric finite-volume (FV) axial conduction and coupled to a newly derived *displacement-controlled equibiaxial Masing--Coffin--Manson--Miner solver* across Cases 1--6 and $1$--$100" Hz"$; (ii) we design a *dual-network pure-NumPy PINN architecture* combining a *label-free dimensionless thermal-kernel operator network (Network A)* with a *hard-constrained semi-infinite ansatz* and a *staged physics-regularized fatigue network (Network B)*; and (iii) we execute an unusually transparent empirical audit---comprising 24 data-efficiency models, 24 physics-weight sweeps, 10 term-ablation models, 162 2-D/truth verification points, 5-seed ensemble recalibration ($k = 2.02$), exact $2^5$ Shapley interaction mapping, and a documented erratum resolution proving why surrogate coolant optimization must pair physics-monotonic temperature screening with numerical knee verification.

The remainder of this paper is structured as follows. Section 2 derives the coupled Gnielinski cooling, harmonic and 2-D FV heat-conduction models, and equibiaxial Masing--Coffin--Manson--Miner fatigue equations. Section 3 formulates Networks A and B, training protocols, and Sobol/Shapley diagnostics. Section 4 quantifies frequency scaling ($1$--$100" Hz"$), multi-case fatigue lives (Cases 1--6), and coolant sensitivity. Section 5 evaluates Network A accuracy against 2-D FV, dissects physics-consistency ablations versus ANN and closed-form baselines, and analyzes global explainability and UQ calibration. Section 6 resolves the minimum-pump-power coolant selection law, establishes multi-case thermal power ceilings under $T_"max" <= 300 degree"C"$, and states validity limits and bit-exact reproducibility protocols. Section 7 summarizes conclusions.

= Thermomechanical, Cooling, and Fatigue Constitutive Models

== Dynamic thermal loading, Gnielinski cooling, and OFHC copper properties

For each coil configuration (Case 1 C1--C5, Case 2 C1--C3 at $2" Hz"$, Case 3 C2--C4, Case 4 C3--C5, Case 5 C1--C4, Case 6 C2--C5), full-orbit relativistic Boris + space-charge simulations [4] supply the dynamic axial power density $q_"ax" (z, t)$ across $N_t = 128$ snapshots per sweep period on a $2" mm"$ axial grid ($z in [0, 0.69]" m"$). Because electron-gun emission carries intrinsic azimuthal modulation $g(phi) = 1 + 0.10 cos(phi - 40 degree) + 0.05 cos(2 phi - 100 degree)$ with peaking factor $kappa_phi = 1.149$ [4, 23], thermal and fatigue evaluations are performed along the hottest azimuthal slice $phi^*$ where $q(z, phi^*, t) = q_"ax" (z, t) kappa(z)$ and $kappa(z) = max_phi [overline(q)(phi, z) slash overline(q)_"ax" (z)]$. At $1" MW"$ RF output ($P_"coll" = 1.00" MW"$), the resulting periodic thermal load exhibits sharp twice-per-period electron-beam pulses with instantaneous crest factors ($"crest" = q_"inst" / overline(q)$) of $13.2$ (Case 2) to $19.1$ (Case 1), producing instantaneous hot-spot spikes of $q_"inst" approx 5100" W cm"^(-2)$ at $1" MW"$ and $10300" W cm"^(-2)$ at $2" MW"$ (@fig-thermo-bc(i2)).

#figure(
  nf_table(
    columns: (32%, 34%, 34%),
    align: (left, left, left),
    ([Parameter / Property], [Value / Temperature Dependence], [Basis / Reference]),
    ([Wall geometry ($R_w$, $d$, $L$)], [$0.175" m"$, $10" mm"$, $0.69" m"$ ($d/R_w = 0.057$)], [OFHC Cu cylinder [4, 5]]),
    ([Baseline thermal props ($lambda_0, rho, c_p$)], [$390" W m"^(-1)" K"^(-1)$, $8930" kg m"^(-3)$, $385" J kg"^(-1)" K"^(-1)$], [Diffusivity $a = 1.13 times 10^(-4)" m"^2" s"^(-1)$]),
    ([Coolant channel ($D_h, T_w$)], [$D_h = 8" mm"$, $T_w = 40 degree"C"$ (IAPWS ~1 MPa)], [Nominal $h = 5.0 times 10^4" W m"^(-2)" K"^(-1)$ ($v approx 11.3" m s"^(-1)$)]),
    ([Young's modulus $E(T)$], [$(117.0 - 0.040(T - 20))" GPa"$], [Annealed OFHC Cu fit ($nu = 0.34$) [24, 25]]),
    ([Thermal expansion $alpha(T)$], [$(16.6 + 0.0045(T - 20)) times 10^(-6)" K"^(-1)$], [Linear thermal expansion [24, 25]]),
    ([Tensile / Yield strength ($S_u, S_y$)], [$S_u = 220 - 0.22(T-20)$, $S_y = 69 - 0.06(T-20)" MPa"$], [Annealed OFHC Cu ($20$--$400 degree"C"$) [24, 26]]),
    ([Thermal conductivity $lambda(T)$], [$(398.0 - 0.068(T - 20))" W m"^(-1)" K"^(-1)$], [Stress/material softening scaling [24, 25]]),
    ([CMB fatigue parameters ($20 degree"C"$)], [$sigma'_f = 330" MPa"$, $b = -0.10$, $epsilon'_f = 0.45$, $c = -0.55$], [Strength terms scaled by $S_u (T) slash 220" MPa"$ [26, 27]]),
    ([Masing cyclic curve ($20 degree"C"$)], [$K' = 450" MPa"$, $n' = 0.30$], [Scaled by $S_u (T) slash 220" MPa"$ [12, 27]]),
    ([CW pulse duration & constraint], [$t_p = 800" s"$, $chi = 0.5$], [ITER-class macro-pulse body constraint [1, 7]]),
  ),
  caption: [Collector wall geometry, cooling-channel parameters, temperature-dependent annealed OFHC copper properties, and cyclic low-cycle fatigue constitutive constants.],
) <tbl-mat>

Outer-wall convective cooling is modeled directly from fluid mechanics for $T_w = 40 degree"C"$ water in an annulus of hydraulic diameter $D_h = 8" mm"$ (@fig-thermo-bc(i1), (i3)) using IAPWS-fitted fluid properties ($k_w = 0.5706 + 1.756 times 10^(-3) T - 6.46 times 10^(-6) T^2" W m"^(-1)" K"^(-1)$, $mu = 2.414 times 10^(-5) dot 10^(247.8/(T + 133.15))" Pa s"$, $rho_w = 1000 - 0.0178(T - 4)^(1.7)" kg m"^(-3)$, $c_(p,w) = 4180" J kg"^(-1)" K"^(-1)$) and the Gnielinski turbulent correlation ($"Re" > 3000$) [25, 28]:
$ f_D = (0.790 ln "Re" - 1.64)^(-2), quad "Nu" = ( (f_D / 8)("Re" - 1000)"Pr" ) / ( 1 + 12.7 sqrt(f_D / 8)("Pr"^(2/3) - 1) ), quad h(v) = ("Nu" dot k_w) / D_h, $ <eq-gnielinski>
together with Darcy frictional pumping power per unit channel wall area $dot(W)_"pump" = ( (Delta p) / (Delta L) ) v = (f_D rho_w v^3) / (2 D_h) prop v^(2.75)$. Across coolant velocities $v = [5, 12, 30, 55]" m s"^(-1)$, @eq-gnielinski yields $h = [2.49, 5.25, 11.5, 19.4] times 10^4" W m"^(-2)" K"^(-1)$ (following $h prop v^(0.86)$), matching the nominal $h = 5 times 10^4" W m"^(-2)" K"^(-1)$ benchmark at $v approx 11.3" m s"^(-1)$ (@tbl-mat).

#figure(
  image("figures_paper2/fig01_thermo_model_bc.jpeg", width: 95%),
  caption: [Thermomechanical model and dynamic thermal loading: (i1) $10" mm"$ OFHC copper wall with time-periodic inner heat flux, convective outer cooling, and bending-restrained equibiaxial shell stress boundary conditions; (i2) instantaneous Case 1 hot-spot flux waveforms at $z = 175" mm"$ showing $2600$--$10300" W cm"^(-2)$ twice-per-period spikes across $0.5$--$2.0" MW"$; (i3) theoretical Gnielinski heat-transfer coefficient $h(v)$, Reynolds number $"Re"$, and Nusselt number $"Nu"$ versus coolant velocity ($D_h = 8" mm"$, $T_w = 40 degree"C"$).],
) <fig-thermo-bc>

== Exact harmonic thermal impedance, transient startup, and 2-D FV benchmark

Because the wall thickness-to-radius ratio is small ($d / R_w = 0.057$, curvature correction $<3\%$), radial heat conduction obeys the 1-D linear heat equation with periodic surface flux $q(t) = sum_(n=-N_h)^(N_h) Q_n e^(j n omega_0 t)$ ($omega_0 = 2 pi f$):
$ rho c_p (partial T) / (partial t) = lambda (partial^2 T) / (partial x^2), quad -lambda (partial T) / (partial x) |_(x=0) = q(t), quad -lambda (partial T) / (partial x) |_(x=d) = h (T - T_w). $ <eq-heat1d>
Letting $kappa_n = sqrt(j n omega_0 / a)$, exact frequency-domain separation yields the analytical periodic steady-state temperature profile and through-thickness mean $overline(T)(t) = d^(-1) integral_0^d T(x, t) d x$:
$ T(x, t) = T_w + Q_0 [ 1 / h + (d - x) / lambda ] + "Re" sum_(n>=1) 2 Q_n G_n (x) e^(j n omega_0 t), $ <eq-exact-t>
$ G_n (x) = A_n cosh(kappa_n x) - sinh(kappa_n x) / (lambda kappa_n), quad A_n = (lambda kappa_n cosh(kappa_n d) + h sinh(kappa_n d)) / (lambda kappa_n (lambda kappa_n sinh(kappa_n d) + h cosh(kappa_n d))). $ <eq-gn>
Note that the surface thermal impedance $Z_n = G_n (0)$ transitions cleanly from the low-frequency total series resistance $1/h + d/lambda$ to the high-frequency semi-infinite limit $Z_n -> (lambda kappa_n)^(-1)$, causing surface temperature ripple amplitude $Delta T_"pp"$ to decay as $f^(-1/2)$. Startup transient temperature rise from $T(x, 0) = T_w$ is computed using a 41-cell geometrically refined Crank--Nicolson finite-volume solver ($Delta t <= min(2" ms", 1/(64 f))$), agreeing with @eq-exact-t within $<1.2\%$ once periodic equilibrium is established ($t >= 4" s"$). To quantify axial thermal smoothing omitted by 1-D radial strips, a full 2-D axisymmetric harmonic finite-volume solver (Wall2D, $2" mm"$ axial bins $times$ $22$ radially graded cells with expansion ratio $1.25$, up to $N_h = 32$--$48$ harmonics) is solved explicitly across $(r, z)$ in the frequency domain as an independent high-fidelity benchmark.

== Equibiaxial strain-controlled Masing mechanics and cumulative damage

In a long thin cylindrical shell whose radial bending is suppressed by axial symmetry and outer support rings, a surface temperature excursion $T_s (t) - overline(T)(t)$ develops equal hoop and axial compressive thermal stresses while radial stress vanishes at the inner vacuum boundary ($sigma_r = 0$):
$ sigma_theta (t) = sigma_z (t) = - (E alpha) / (1 - nu) [T_s (t) - overline(T)(t)]. $ <eq-thermo-stress>
Crucially, thermal loading is *displacement-controlled*, not load-controlled. Applying the notch-oriented Neuber rule ($Delta sigma thin Delta epsilon = (Delta sigma_e)^2 / E$) incorrectly amplifies inelastic strain above the kinematic limit (@fig-ofhc-masing(c)). Instead, we enforce strict *displacement-controlled equibiaxial Masing mechanics* [11, 12]: given an imposed in-plane mechanical strain range $e = alpha Delta T_"eff" = Delta sigma_e (1 - nu) / E$ (where $Delta sigma_e$ is the pseudo-elastic stress range from ASTM E1049-85 periodic rainflow counting of @eq-thermo-stress, retaining ranges $>0.2" MPa"$), the von Mises equivalent strain range $Delta epsilon_"eq" = e / (1 - nu^*)$ evolves through the effective elastoplastic Poisson ratio $nu^* = 0.5 - (0.5 - nu) ((Delta sigma) / E) / (Delta epsilon_"eq")$ along the Masing cyclic stress--strain branch $Delta epsilon_"eq" (Delta sigma) = (Delta sigma) / E + 2 (Delta sigma / (2 K'))^(1/n')$. Eliminating $nu^*$ produces a strictly monotonic scalar root equation solved to machine tolerance via 80-step bisection:
$ F(Delta sigma) = 1 / 2 [ (Delta sigma) / E + 2 ( (Delta sigma) / (2 K') )^(1 / n') ] + (1 / 2 - nu) (Delta sigma) / E - e = 0, $ <eq-masing-eq>
bounded cleanly between the pure elastic asymptote $Delta epsilon_"eq" = e / (1 - nu)$ and the incompressible plastic asymptote $Delta epsilon_"eq" = 2 e$.

#figure(
  image("figures_paper2/fig02_ofhc_cmb_masing.png", width: 95%),
  caption: [Constitutive material and cyclic mechanics models for annealed OFHC copper: (a) thermal softening of normalized $E$, $S_u$, $S_y$, $alpha$, and $lambda$ over $20$--$400 degree"C"$ (legend lists $20 degree"C"$ values); (b) temperature-dependent Coffin--Manson--Basquin curves showing the elastic--plastic regime transition $N_t approx 3.9 times 10^4$ cycles between $0.25" MW"$ ($N_c tilde.op 10^7$) and $1.0" MW"$ ($N_c tilde.op 1.5 times 10^4$) operating bands; (c) equibiaxial strain-controlled Masing formulation @eq-masing-eq (solid blue) bounded by elastic and $2 alpha Delta T$ plastic limits vs. load-controlled Neuber over-prediction at $290 degree"C"$.],
) <fig-ofhc-masing>

Crack-initiation cycle count $N_c$ at peak cycle temperature $T_"max"$ follows the temperature-scaled Coffin--Manson--Basquin (CMB) relation [26, 27] (@fig-ofhc-masing(b)):
$ (Delta epsilon_"eq") / 2 = (sigma'_f (T)) / E(T) (2 N_c)^b + epsilon'_f (2 N_c)^c, $ <eq-cmb>
where strength coefficients $sigma'_f (T)$ and $K' (T)$ scale linearly with $S_u (T) slash S_u (20 degree"C")$ (@tbl-mat). Equating the Basquin elastic and Coffin--Manson plastic branches yields the regime-transition life $N_t = 0.5 [epsilon'_f E / sigma'_f]^(1/(b-c)) approx 3.9 times 10^4$ cycles: above $N_t$ ($0.25" MW"$), elastic strain dominates and life scales sensitively as $Delta epsilon^(-10)$; below $N_t$ ($1.0$--$2.0" MW"$), cyclic plasticity dominates and sensitivity flattens toward $Delta epsilon^(-1.8)$. Superimposing the $800" s"$ CW macro-pulse cycle---whose pseudo-elastic stress range $Delta sigma_p = (E alpha)/(1 - nu)[(overline(T)_s - overline(T)) + chi (overline(T) - T_w)]$ includes partial radial constraint $chi = 0.5$ of the hot band by the cooler unheated collector structure---gives total Miner cumulative damage per pulse and initiation pulse count $N_p$:
$ D = f t_p sum_i n_i / N_i + 1 / N_(p,"cycle"), quad N_p = 1 / D. $ <eq-miner>
Note explicitly that $N_p$ represents unfactored *crack-initiation life* using annealed OFHC literature curves without surface-roughness, size, creep-hold, or engineering knock-down factors (typical absolute uncertainty 2--3×, whereas relative cross-case and cross-waveform trends are robust).

= Dual-Network Physics-Informed Neural Operator Architecture

== Network A: Label-free thermal-kernel operator PINN

To evaluate arbitrary multi-harmonic surface heat-flux waveforms $q(z, t)$ across any power, sweep frequency, and coolant velocity without repeated PDE solves, Network A learns the dimensionless complex thermal harmonic Green kernel $hat(g)(eta; "Fo", "Bi")$ directly from the governing PDE without a single labeled training sample (@fig-pinn-flow and @fig-pinn-arch). Defining the effective Fourier number $"Fo" = a / (n f d^2)$, stretched coordinate $eta = (x / d) / sqrt("Fo")$, Biot number $"Bi" = h d / lambda$, and adaptive domain cutoff $eta_b = min("Fo"^(-1/2), 6)$ (exponential radiation truncation error $e^(-6 sqrt(pi)) approx 2.4 times 10^(-5)$), @eq-heat1d transforms into a canonical dimensionless boundary-value problem:
$ hat(g)''(eta) = 2 pi j hat(g)(eta), quad -hat(g)'(0) = 1, quad -hat(g)'(eta_b) = cases("Bi" sqrt("Fo") thin hat(g)(eta_b) & (eta_b < 6), (1 + j) sqrt(pi) thin hat(g)(eta_b) & (eta_b = 6)). $ <eq-neta-pde>
Crucially, we embed a *hard-constrained analytical ansatz* decomposing $hat(g)$ into the exact semi-infinite space solution plus a bounded neural correction ($s_u = 0.5$):
$ hat(g)(eta; "Fo", "Bi") = e^(-k eta) / k + s_u u_theta (eta; log_(10) "Fo", "Bi"), quad k = sqrt(2 pi j). $ <eq-neta-ansatz>
Because the analytical term $g_s (eta) = e^(-k eta)/k$ satisfies both $g''_s = 2 pi j g_s$ and the inhomogeneous heated-face flux condition $-g'_s (0) = 1$ identically, the correction network $u_theta = (u_r, u_i)$ obeys a homogeneous PDE $u'' - 2 pi j u = 0$, a homogeneous Neumann condition $u'(0) = 0$ at $eta = 0$, and an inhomogeneous Robin/radiation source at the backface $eta = eta_b$. A $3 -> 40 -> 40 -> 40 -> 2$ `tanh` multilayer perceptron (MLP) maps normalized inputs $(2 eta / eta_b - 1, log_(10) "Fo" in [-4.0, 0.3], "Bi" in [0.6, 5.1])$ to $(u_r, u_i)$, trained in pure NumPy via exact forward-tangent second-derivative propagation ($h'' = (1 - h^2) W h'' - 2 h (1 - h^2)(W h')^2$) and custom reverse-mode automatic differentiation (Adam, $5000$ steps, exponential LR $3 times 10^(-3) -> 10^(-4)$) minimizing:
$ cal(L)_A = chevron.l |u'' - 2 pi j u|^2 chevron.r_Omega + 10 chevron.l |u'(0)|^2 chevron.r_(eta=0) + 10 chevron.l |u'(eta_b) + beta u(eta_b) + g'_s (eta_b) + beta g_s (eta_b)|^2 chevron.r_(eta=eta_b), $ <eq-loss-a>
over $n_"col" = 1024$ interior and $n_"bc" = 256$ boundary collocation points per iteration. Once trained, Network A acts as a mesh-free thermal operator reconstructing full spatio-temporal wall fields $T(x, t)$ for any waveform via $Z_n (x) = (d / lambda) sqrt("Fo"_n) thin hat(g)(x / (d sqrt("Fo"_n)); "Fo"_n, "Bi")$.

#figure(
  image("figures_paper2/fig05_pinn_workflow.jpeg", width: 92%),
  caption: [Dual-network physics-informed thermal--fatigue workflow implemented purely in NumPy with reverse-mode automatic differentiation and Adam optimization: upper branch (Network A, label-free thermal-kernel operator) reconstructs wall temperatures $T(z, x, t)$ via harmonic superposition; lower branch (Network B) compresses dynamic heat loads into $(overline(q)/P, "crest")$ descriptors and enforces energy conservation, Coffin--Manson--Basquin, Miner damage upper bounds, and physical monotonicity for sensitivity attribution and parameter optimization.],
) <fig-pinn-flow>

#figure(
  image("figures_paper2/fig06_pinn_arch_losses.jpeg", width: 92%),
  caption: [Neural architectures and loss formulations: (b1) Network B ($5 -> 48 -> 48 -> 48 -> 5$ `tanh`, Glorot initialization, deterministic seed 1234) and Network A ($3 -> 40 -> 40 -> 40 -> 2$); (b2) exact PDE/boundary loss $cal(L)_A$ and composite data + 4-term physics-consistency loss $cal(L)_B$ evaluated across $160$ labeled samples and $2048$ unlabeled Sobol collocation points.],
) <fig-pinn-arch>

== Network B: Staged physics-regularized fatigue surrogate and baselines

Evaluating rainflow + bisection + CMB integration across thousands of candidate operating points and sensitivity ensembles is accelerated by Network B, which maps a compact 5-D input vector $bf(x) = (P, log_(10) f, v, overline(q)/P, "crest")$---where $(overline(q)/P, "crest")$ encodes the 2-D spatiotemporal waveform signature of each coil case---onto five coupled targets $bf(y) = (overline(T), T_"max", Delta epsilon_"eq", log_(10) N_c, log_(10) N_p)$ (@fig-pinn-arch(b1)). A $5 -> 48 -> 48 -> 48 -> 5$ `tanh` network is trained on deterministic scrambled Sobol datasets (@tbl-pinn-spec): $160$ training, $64$ validation, and $256$ interpolation test samples spanning $P in [0.25, 2.0]" MW"$, $f in [1, 100]" Hz"$, and $v in [5, 55]" m s"^(-1)$ across Cases 1--6, alongside $96$ out-of-distribution extrapolation samples ($P in [2.0, 2.5]" MW"$, $f in [100, 150]" Hz"$, $v in [55, 65]" m s"^(-1)$) and $2048$ unlabeled collocation points. Note that Network B labels assume fixed 1 MW waveform shapes scaled in time and power; above $5" Hz"$ this intentionally isolates intrinsic thermal-frequency scaling without high-frequency eddy distortion, whereas below $5" Hz"$ ($I_"pk" <= 35" A"$) it matches redesigned EC-FIDE simulations directly ($4.2$ vs. $4.24$ pulses at $1" MW", 5" Hz"$).

#figure(
  nf_table(
    columns: (24%, 38%, 38%),
    align: (left, left, left),
    ([Component], [Network A (Thermal Kernel Operator)], [Network B (Thermomechanical Life Surrogate)]),
    ([Topology & activation], [$3 -> 40 -> 40 -> 40 -> 2$ (`tanh`, $s_u = 0.5$)], [$5 -> 48 -> 48 -> 48 -> 5$ (`tanh`, Glorot init, seed 1234)]),
    ([Inputs / Outputs], [$(eta/eta_b, log_(10) "Fo", "Bi") arrow.r (u_r, u_i)$], [$(P, log_(10) f, v, overline(q)/P, "crest") arrow.r (overline(T), T_"max", Delta epsilon, log_(10) N_c, log_(10) N_p)$]),
    ([Datasets (Sobol)], [Label-free: $1024$ interior + $256$ BC collocation pts/step], [$160$ train, $64$ val, $256$ interp test, $96$ extrap, $2048$ collocation]),
    ([Training schedule], [$5000$ steps, Adam LR $3 times 10^(-3) -> 10^(-4)$], [$4500$ data warmup + $4 times 1000$ staged physics steps (stop-grad aux refresh)]),
    ([Physics weights], [$w_"PDE" = 1$, $w_"BC0" = 10$, $w_"BC1" = 10$], [$w = (w_E, w_"CM", w_M, w_"mono") = (1.0, 0.3, 0.3, 1.0)$]),
    ([Baseline comparisons], [Exact analytical slab solution @eq-gn & 2-D FV], [Pure-data ANN ($7500$ steps); closed-form semi-infinite flash + CMB]),
  ),
  caption: [Summary of dual-network PINN architectures, Sobol datasets, training schedules, physics-loss weights, and baseline models.],
) <tbl-pinn-spec>

Network B minimizes $cal(L)_B = cal(L)_"data" + w_E cal(L)_E + w_"CM" cal(L)_"CM" + w_M cal(L)_M + w_"mono" cal(L)_"mono"$ (@fig-pinn-arch(b2)), enforcing four physical laws over all $2048$ unlabeled collocation points after a $4500$-step data-only warmup (with $4 times 1000$-step staged refreshes of stop-gradient reference temperatures $T_"max,ref"$ and macro-pulse damage $D_p$):
$ cal(L)_E = chevron.l [ (overline(T) - T_w - overline(q)(1/h + d/lambda)) / 100 ]^2 chevron.r, quad cal(L)_"CM" = chevron.l [ ln((Delta epsilon_"eq") / 2) - ln( (sigma'_f (T_"ref")) / E (2 N_c)^b + epsilon'_f (2 N_c)^c ) ]^2 chevron.r, $ <eq-loss-b1>
$ cal(L)_M = chevron.l ReLU( log_(10) N_p - log_(10) ( N_c / (f t_p) ) )^2 chevron.r, \
  cal(L)_"mono" = chevron.l ReLU(-partial_P T_"max")^2 + ReLU(partial_v overline(T))^2 + ReLU(partial_P N_p)^2 chevron.r. $ <eq-loss-b2>
Here $cal(L)_E$ enforces steady global energy balance, $cal(L)_"CM"$ enforces exact differential compatibility between predicted strain and cycle count, $cal(L)_M$ penalizes unphysical one-sided violations of Miner's upper bound ($N_p <= N_c / (f t_p)$), and $cal(L)_"mono"$ penalizes sign reversals along finite-difference steps $Delta = 0.05$ in normalized coordinates. For benchmarking, we also train an identical pure-data ANN twin ($7500$ iterations) and evaluate the standard engineering closed-form approximation: 1-D steady mean $overline(T) = T_w + overline(q)(1/h + d/lambda)$ plus semi-infinite single-pass flash ripple $Delta T = 2 q_"inst" sqrt(t_d / (pi lambda rho c_p))$ ($t_d = (2 f dot "crest")^(-1)$), biaxial Masing strain, and $2$ cycles per period. Global explainability computes 4096-point scrambled-Sobol Saltelli/Jansen first-order ($S_1$) and total ($S_T$) indices [29], exact Shapley values across all $2^5 = 32$ feature coalitions [30], and pairwise $P times f$ Shapley interaction values.

= Swept Wall Thermal Dynamics and Thermomechanical Fatigue Life

== Frequency scaling (1--100 Hz) and the eddy-distortion thermal minimum

To quantify the trade-off between faster sweep cycles and eddy shielding, EC-FIDE designs were re-synthesized independently at ten discrete frequencies $f in [1, 100]" Hz"$ (Case 1, $1" MW"$, $2$ ILC iterations, $64$ time snapshots) and solved via Crank--Nicolson startup and exact periodic analysis (@tbl-freq and @fig-freq-temp). Startup transients reach periodic equilibrium within $3$--$4" s"$ (@fig-freq-temp(a)), governed by the $10" mm"$ copper thermal diffusion time $d^2 / a approx 0.9" s"$ plus outer convective resistance.

#figure(
  nf_table(
    columns: (7%, 9%, 8%, 9%, 9%, 10%, 10%, 9%, 10%, 9%, 10%),
    align: (center, center, center, center, center, center, center, center, center, center, center),
    ([$f$ (Hz)], [$I_"pk"$ (A)], [$V_"pk"$ (V)], [$P_"Cu"$ (W)], [$P_"ed"$ (W)], [$q_"max"$ ($"W cm"^(-2)$)], [$T_(s,"max")$ ($degree"C"$)], [$Delta T_"pp"$ (K)], [$Delta epsilon_"eq"$ (%)], [$N_c$], [$N_p$ (800 s)]),
    ([1], [18.2], [20], [115], [2.2], [285], [424], [320], [0.942], [2.82e+03], [3.53]),
    ([2], [21.7], [23], [135], [8.9], [287], [352], [228], [0.695], [5.71e+03], [3.57]),
    ([3], [25.8], [26], [169], [20.0], [290], [318], [187], [0.574], [9.11e+03], [3.79]),
    ([*5*], [*34.4*], [*36*], [*274*], [*55.4*], [*294*], [*287*], [*142*], [*0.451*], [*1.70e+04*], [*4.24*]),
    ([7], [42.2], [51], [429], [108.5], [298], [272], [121], [0.378], [2.75e+04], [4.91]),
    ([10], [51.7], [80], [750], [221.0], [303], [260], [103], [0.323], [4.35e+04], [5.43]),
    ([15], [62.1], [165], [1502], [495.0], [318], [254], [87], [0.270], [7.63e+04], [6.36]),
    ([20], [74.3], [270], [2508], [877.3], [330], [*252*], [78], [0.240], [1.14e+05], [*7.12*]),
    ([50], [156.9], [1063], [12974], [5315.6], [432], [283], [59], [0.185], [2.73e+05], [6.83]),
    ([100], [252.6], [2328], [41334], [19219.5], [585], [343], [48], [0.149], [5.55e+05], [6.93]),
  ),
  caption: [Sweep-frequency parametric study for Case 1 at $1" MW"$ ($h = 5 times 10^4" W m"^(-2)" K"^(-1)$, $T_w = 40 degree"C"$), with independent EC-FIDE + ILC redesign at each frequency. At $5" Hz"$ on the same window, conventional SIN yields $q_"max" = 916" W cm"^(-2)$, $T_(s,"max") = 606 degree"C"$, $N_p = 1.13$; TRI yields $859" W cm"^(-2)$, $563 degree"C"$, $N_p = 1.44$.],
) <tbl-freq>
#tnote[Note: The $5" Hz"$ frequency-sweep design uses 2 ILC iterations (64 time points, $T_(s,"max") = 287 degree"C"$, $N_p = 4.24$), differing slightly from the 3-ILC, 128-point main Case 1 design in @tbl-cases-life ($298 degree"C"$, $N_p = 3.87$). Baseline comparison [8] yielded $T_"max" = 379, 312, 276, 225, 250 degree"C"$ at $1, 2, 5, 10, 20" Hz"$.]

Two competing thermal components govern $T_(s,"max")(f)$ (@fig-freq-temp(c)):
1. _Time-averaged baseline:_ $T_w + overline(q)(1/h + d/lambda)$ remains nearly flat at $170$--$191 degree"C"$ up to $20" Hz"$, then surges to $237 degree"C"$ ($50" Hz"$) and $307 degree"C"$ ($100" Hz"$) because severe eddy shielding ($|H| approx 0.04$ at $100" Hz"$) and $N_h = 10$ harmonic truncation distort the sweep plateau and elevate $q_"max"$ to $432$--$585" W cm"^(-2)$.
2. _Periodic surface ripple:_ $Delta T_"pp"$ scales closely with the semi-infinite thermal impedance asymptote $f^(-0.47)$, falling monotonically from $320" K"$ ($1" Hz"$) through $142" K"$ ($5" Hz"$) to $78" K"$ ($20" Hz"$) and $48" K"$ ($100" Hz"$). Corresponding thermal penetration depths $delta_"th" = sqrt(a / (pi f)) = [6.0, 2.7, 1.3, 0.6]" mm"$ at $[1, 5, 20, 100]" Hz"$ explain the through-thickness temperature envelopes in @fig-freq-temp(d): at $1" Hz"$, ripple penetrates the full $10" mm"$ wall ($approx 35" K"$ backface swing), whereas at $100" Hz"$ fluctuations are confined to the inner $1$--$2" mm"$ while the entire curve shifts right due to elevated mean heat flux.

Consequently, peak surface temperature $T_(s,"max")(f)$ passes through a distinct minimum of $252 degree"C"$ at $20" Hz"$ before rebounding to $343 degree"C"$ at $100" Hz"$. However, reaching $20" Hz"$ demands $I_"pk" = 74.3" A"$ ($270" V"$, $2.51" kW"$ Cu loss, $877" W"$ eddy loss), violating the $35" A"$ hardware cap located between $5$ and $7" Hz"$ (@fig-life-physics(a)). Moreover, while single-cycle initiation life $N_c$ rises 40× from $1$ to $20" Hz"$ ($N_c prop f^(1.24)$ since $Delta epsilon_"eq" prop f^(-0.46)$ across the CMB slope $d log N_c slash d log Delta epsilon approx -2.7$), the number of sweep cycles per $800" s"$ pulse grows proportionally with $f$, leaving net pulse life scaling weakly as $N_p prop f^(0.24)$: from $3.53$ pulses at $1" Hz"$ to $4.24$ at $5" Hz"$ and plateauing near $7.12$ at $20" Hz"$ (@fig-life-physics(b))—corroborating operational experience on DIII-D/ITER collectors [7]. Crucially, within the $5" Hz"$, $35" A"$ hardware window, EC-FIDE still lifts $N_p$ by 3--4× ($4.24$ vs. $1.13$ SIN and $1.44$ TRI) while cutting $T_(s,"max")$ by $276$--$319" K"$ (@fig-life-physics(c)).

#figure(
  image("figures_paper2/fig03_freq_wall_temp.jpeg", width: 92%),
  caption: [Wall thermal response across sweep frequencies $1$--$100" Hz"$ (Case 1, $1" MW"$, $h = 5 times 10^4" W m"^(-2)" K"^(-1)$, $T_w = 40 degree"C"$): (a) 0--6 s startup transient via 1-D Crank--Nicolson; (b) periodic steady-state surface (solid) and wall-mean (dashed) temperatures (100 Hz rendered as 10-period min--max band); (c) frequency scaling of $T_(s,"max")$, time-mean peak, and $Delta T_"pp"$ ($prop f^(-1/2)$ reference); (d) periodic through-wall min/max temperature envelopes at each frequency's life-limiting axial coordinate.],
) <fig-freq-temp>

== Multi-case fatigue performance, coolant saturation, and engineering remedies

Evaluating the complete $3$-ILC, $128$-snapshot dynamic designs across all six coil configurations at $0.25$--$1.5" MW"$ exposes critical design sensitivities (@tbl-cases-life and @fig-life-physics(d)--(f)). At $1" MW"$, full-span five- and four-coil configurations (Cases 1, 3, 4, 5, 6 at $5" Hz"$) exhibit $T_(s,"max") = 293$--$307 degree"C"$, $Delta T_"pp" = 141$--$156" K"$, $Delta epsilon_"eq" = 0.422$--$0.477\%$, and $N_p = 3.60$--$4.98$ pulses. Case 4 achieves the longest 1 MW life ($4.98$ pulses) due to slightly lower instantaneous turnaround peaking ($Delta T_"pp" = 141" K"$), whereas the C1--C3 fault mode (Case 2, forced down to $2" Hz"$) suffers a doubled thermal ripple ($Delta T_"pp" = 301" K"$, reflecting both $f^(-1/2)$ scaling and higher $438.9" W cm"^(-2)$ heat flux) and $T_(s,"max") = 471 degree"C"$, compressing initiation life to $1.87$ pulses.

#figure(
  nf_table(
    columns: (17%, 6%, 10%, 9%, 10%, 10%, 10%, 10%, 9%, 9%),
    align: (left, center, center, center, center, center, center, center, center, center),
    ([Coil case], [$f$ (Hz)], [$T_(s,"max")$ ($degree"C"$)], [$Delta T_"pp"$ (K)], [$Delta epsilon_"eq"$ (%)], [$N_c$ (1 MW)], [$N_p$ @ 1 MW], [$N_p$ @ 0.25 MW], [$N_p$ @ 0.5 MW], [$N_p$ @ 1.5 MW]),
    ([Case 1 (C1--C5)], [5], [298], [152], [0.465], [1.55e+04], [3.87], [743], [19.3], [1.51]),
    ([Case 2 (C1--C3)], [2], [471], [301], [0.906], [3.00e+03], [1.87], [105], [11.1], [0.694]),
    ([Case 3 (C2--C4)], [5], [307], [156], [0.477], [1.44e+04], [3.60], [747], [22.5], [1.37]),
    ([Case 4 (C3--C5)], [5], [294], [141], [0.422], [1.99e+04], [*4.98*], [*266*], [21.4], [1.56]),
    ([Case 5 (C1--C4)], [5], [293], [150], [0.456], [1.64e+04], [4.09], [774], [19.4], [1.49]),
    ([Case 6 (C2--C5)], [5], [302], [153], [0.467], [1.53e+04], [3.81], [740], [21.9], [1.45]),
  ),
  caption: [Full-orbit thermomechanical low-cycle fatigue lives ($N_p$, unfactored 800 s crack-initiation pulses; $h = 5 times 10^4" W m"^(-2)" K"^(-1)$) across coil configurations Cases 1--6 at $1" MW"$ and under per-power minimum-copper-loss window optimization ($0.25, 0.5, 1.5" MW"$).],
) <tbl-cases-life>

Two sharp physical diagnostics emerge from @tbl-cases-life and @fig-life-physics(d)--(f):
+ _Low-power window contraction penalty:_ Under the per-power minimum-copper-loss schedule [4], $0.25" MW"$ operation shrinks the sweep stroke to save coil $I^2 R$ power—dropping Case 4 life to $266$ pulses (vs. $740$--$774$ in Cases 1, 3, 5, 6) because Case 4 selects a compact $280$--$360" mm"$ corridor ($281" W cm"^(-2)$) in the elastic CMB regime ($Delta epsilon^(-7.7)$ amplification). Keeping the full $1" MW"$ wide sweep stroke down at $0.25" MW"$ (@fig-life-physics(e)) raises Cases 1, 3–6 to $(4$--$10) times 10^3$ pulses; thus *low-power CW operation should maintain wide sweep spans rather than conserving coil ohmic power*.
+ _Coolant velocity decoupling & turnaround failure:_ Raising coolant velocity from $5$ to $55" m s"^(-1)$ (@fig-life-physics(d)) lowers $T_(s,"max")$ monotonically from $356 degree"C"$ to $255 degree"C"$, yet leaves thermal ripple $Delta T_"pp" approx 152" K"$ invariant, lifting $N_p$ only modestly from $3.5$ to $4.2$ pulses (saturating near $16" m s"^(-1)$). Axial life mapping (@fig-life-physics(f)) confirms that initiation failure concentrates exclusively at the turnaround extrema ($z approx 160$--$180" mm"$ and $580$--$600" mm"$), while the central plateau enjoys $10^2$--$10^4 times$ longer life.

Collectively, these results prove that annealed OFHC copper cannot sustain multi-thousand-pulse $1" MW"$ CW operation by faster sweeping or higher coolant velocity alone; durable multi-thousand-pulse life requires (i) broadening instantaneous beam footprints or adding azimuthal $E times B$ / multipole dispersion ($Delta T_"pp" prop q_"inst"$) [31], (ii) replacing annealed OFHC with precipitation-hardened CuCrZr or dispersion-strengthened Glidcop (roughly 2--4× strength and LCF improvement) [24, 32], or (iii) applying refractory tungsten surface armor [33].

#figure(
  image("figures_paper2/fig04_fatigue_life_physics.jpeg", width: 92%),
  caption: [Parametric fatigue-life physics (Case 1 baseline unless noted): (a) pulse life $N_p$ and required peak coil current vs. sweep frequency ($I_"pk" <= 35" A"$ feasible zone shaded green); (b) equibiaxial equivalent strain range $Delta epsilon_"eq"$ and cycle count $N_c$; (c) 5 Hz comparison of EC-FIDE vs. SIN and TRI; (d) coolant-velocity saturation showing falling $T_(s,"max")$, flat $Delta T_"pp" approx 152" K"$, and saturating $N_p$; (e) $N_p (P_"out")$ across Cases 1--6 using full 1 MW sweep windows; (f) axial life profile pinpointing turnaround failure zones.],
) <fig-life-physics>

= PINN Verification, Physics-Consistency Ablation, and Explainability

== Network A verification against exact impedance and 2-D axisymmetric FV

Network A converges within $500$ Adam iterations (@fig-pinn-verif(l1)), driving interior PDE residual to $tilde.op 4 times 10^(-3)$, backface Robin residual to $tilde.op 10^(-3)$, and heated-face Neumann residual to $tilde.op 4 times 10^(-5)$, achieving a best relative $L_2$ validation error of $6.9\%$ across the entire $(eta, log_(10) "Fo", "Bi")$ domain. Across four decades of harmonic frequency ($0.3$--$1000" Hz"$) and an order-of-magnitude span in heat-transfer coefficient ($h = 2.5 times 10^4$--$2.0 times 10^5" W m"^(-2)" K"^(-1)$), PINN-reconstructed surface thermal impedance magnitudes $|Z(f)|$ agree with @eq-gn to within *$<0.1\%$* (@fig-pinn-verif(l2)), seamlessly capturing both the $1/h + d/lambda$ steady ceiling and the $f^(-1/2)$ semi-infinite asymptote. Phase errors remain *$<1 degree$* throughout $2$--$200" Hz"$ (@fig-pinn-verif(l3)), rising to $tilde.op 8 degree$ only below $1" Hz"$ ($h = 2.5 times 10^4$, exact $-53.5 degree$ vs. PINN $-45.8 degree$) where $"Fo" = a / (f d^2) > 1.1$ crosses the upper edge of the training range ($log_(10) "Fo" <= 0.3$).

#figure(
  image("figures_paper2/fig07_thermal_impedance_verif.jpeg", width: 95%),
  caption: [Verification of label-free thermal-kernel Network A: (l1) exponential learning-rate schedule ($3 times 10^(-3) -> 10^(-4)$ over 5000 steps); (l2) surface thermal impedance magnitude $|Z(f)|$ vs. exact analytical @eq-gn across $h = 2.5 times 10^4$--$2.0 times 10^5" W m"^(-2)" K"^(-1)$ ($<0.1\%$ deviation); (l3) impedance phase $arg Z(f)$ showing $<1 degree$ agreement across $2$--$200" Hz"$ and mild low-frequency boundary error where $"Fo" > 1.1$.],
) <fig-pinn-verif>

Full-collector spatiotemporal comparison against the 2-D axisymmetric FV (Wall2D, 32 harmonics, including axial conduction) on Case 1 ($1" MW", 5" Hz"$) exposes an important modeling boundary (@fig-2dfv-pinn): maximum surface discrepancy is $33.9" K"$ strictly localized along the $10" mm"$-wide upstream turnaround spike at $z approx 175" mm"$. Comparing Network A directly against the exact 1-D periodic analytical solution @eq-exact-t proves that Network A itself introduces only *$0.24" K"$ maximum ($0.035" K"$ mean) surface error* at $5" Hz"$; thus, the $33.9" K"$ offset stems physically from 2-D axial heat conduction ($tilde.op 28" K"$ lateral smoothing of the $10" mm"$ spike across a $10" mm"$ wall, plus $tilde.op 5" K"$ cylindrical finite-volume discretization), meaning 1-D radial modeling and Network A provide a safe $25$--$30" K"$ conservative margin at turnaround hotspots while matching within $<5" K"$ across the plateau. Through-wall temporal snapshots across $x = 0, 1, 3, 10" mm"$ (@fig-throughwall) confirm worst-case full-depth errors of only $12.68, 2.92, 0.66, 0.52" K"$ at $1, 5, 20, 100" Hz"$ (localized at the $x = 10" mm"$ backface phase lead at $1" Hz"$ where $"Fo" > 1$, with inner-surface agreement $<0.3" K"$ across all frequencies).

#figure(
  image("figures_paper2/fig08_2dfv_vs_pinn.jpeg", width: 95%),
  caption: [Spatiotemporal surface temperature verification (Case 1, $1" MW"$, $5" Hz"$): (k1) 2-D axisymmetric finite-volume (Wall2D, 32 harmonics with axial conduction); (k2) Network A 1-D thermal-kernel superposition; (k3) difference $T_"PINN" - T_"FV"$, revealing $33.9" K"$ conservative over-prediction at the narrow $z approx 175" mm"$ turnaround spike from omitted axial conduction and $<5" K"$ difference across the flat plateau.],
) <fig-2dfv-pinn>

#figure(
  image("figures_paper2/fig09_throughwall_profiles.jpeg", width: 95%),
  caption: [Through-wall periodic temperature verification at the Case 1 hot spot ($1" MW"$, depths $x = 0, 1, 3, 10" mm"$): solid curves show exact analytical @eq-exact-t and dashed black curves show Network A superposition across $1, 5, 20, 100" Hz"$ ((n1)--(n4)), achieving $<3" K"$ error at $f >= 5" Hz"$ ($<0.24" K"$ at the heated surface $x = 0$).],
) <fig-throughwall>

== Network B accuracy vs. physics-consistency ablations

Across the $256$-sample interpolation and $96$-sample extrapolation Sobol test sets (@tbl-pinn-acc, @fig-parity, and @fig-residuals), Network B achieves $R^2 (log_(10) N_p) = 0.9944$ ($97.7\%$ within $plus.minus 2 times$ band; test RMSE $0.106$ decades, extrapolation RMSE $0.060$ decades), cleanly outperforming the standard closed-form semi-infinite flash formula ($R^2 (T_"max") = 0.7303$, RMSE $79.1" K"$, $85.9\%$ within $plus.minus 2 times$), which ignores multi-pass thermal build-up and double-peak turnaround overlap (@fig-parity(d3)).

#figure(
  nf_table(
    columns: (20%, 13%, 12%, 13%, 12%, 13%, 8%, 9%),
    align: (left, center, center, center, center, center, center, center),
    ([Model], [$overline(T)$ $R^2$ / RMSE (K)], [$T_"max"$ $R^2$ / RMSE (K)], [$Delta epsilon_"eq"$ $R^2$ / RMSE (%)], [$log_(10) N_c$ $R^2$ / RMSE], [$log_(10) N_p$ $R^2$ / RMSE], [$plus.minus 2 times$ test (%)], [Extrap. RMSE]),
    ([Dual-Net PINN (B)], [0.9984 / 2.83], [0.9978 / 7.20], [0.9943 / 0.0312], [0.9970 / 0.0945], [0.9944 / 0.106], [97.7], [0.060]),
    ([Pure-data ANN], [*0.9979* / 3.27], [*0.9991* / *4.53*], [*0.9994* / *0.0103*], [*0.9990* / *0.0548*], [*0.9985* / *0.0545*], [*99.6*], [*0.046*]),
    ([Closed-form flash], [1.0000 / 3.8e-14], [0.7303 / 79.1], [0.9774 / 0.0622], [0.9523 / 0.377], [0.9749 / 0.225], [85.9], [0.081]),
  ),
  caption: [Accuracy benchmarking on the $n = 256$ Sobol interpolation test set and $n = 96$ out-of-domain extrapolation set ($P = 2.0$--$2.5" MW"$, $f = 100$--$150" Hz"$, $v = 55$--$65" m s"^(-1)$). Test-set physics residual RMS: PINN energy $2.83" K"$, CMB $0.046$, Miner violation $0.0043$ vs. ANN $3.27" K"$, $0.730$, and $0.0123$.],
) <tbl-pinn-acc>

Crucially, however, @tbl-pinn-acc reveals candidly that on clean, noiseless simulation labels with $160$ samples, the pure-data ANN attains slightly lower statistical RMSE ($0.0545$ vs. $0.106$ decades on $log_(10) N_p$) while Network B slashes *Coffin--Manson self-inconsistency by 16× ($0.046$ vs. $0.730$)* and *Miner upper-bound violations by $3 times$ ($0.0043$ vs. $0.0123$)* (@fig-residuals(f2)--(f4)). To isolate precisely when and why physics constraints help, we trained 24 data-efficiency models ($n in \{20, 40, 80, 160\} times 3$ fixed seeds), 24 physics-weight sweeps ($lambda in \{0, 0.1, 0.3, 1, 3, 10\}$), and 10 leave-one-out term ablations evaluated across $2048$ collocation points (@tbl-ablation and @fig-ablation).

#figure(
  nf_table(
    columns: (10%, 15%, 15%, 14%, 11%, 11%, 12%, 12%),
    align: (center, center, center, center, center, center, center, center),
    ([Samples $n$], [Test RMSE $log N_p$ (PINN / ANN)], [Extrap RMSE (PINN / ANN)], [Test RMSE $T_"max"$ (K)], [Monotonicity viol. (%)], [Miner bound viol. (%)], [Energy RMS (K)], [CM resid. RMS]),
    ([20], [0.528 / 0.547], [0.320 / 0.277], [34.0 / 42.7], [12.0 / 3.3], [*4.3* / 44.7], [*7.2* / 23.8], [*0.052* / 1.920]),
    ([40], [0.331 / 0.293], [0.436 / 0.346], [20.2 / 28.6], [*5.6* / 16.6], [*5.2* / 40.4], [*6.3* / 23.4], [*0.041* / 1.951]),
    ([80], [0.137 / 0.121], [0.193 / 0.086], [10.2 / 15.0], [*3.1* / 4.4], [*4.2* / 34.7], [*4.2* / 11.6], [*0.030* / 0.623]),
    ([160], [0.082 / 0.065], [0.090 / 0.102], [5.3 / 5.0], [*3.2* / 3.6], [*3.1* / 28.4], [*3.5* / 4.9], [*0.028* / 0.429]),
  ),
  caption: [Three-seed mean data-efficiency and physical-consistency ablation (PINN vs. ANN across $n = 20$--$160$ labeled samples; consistency metrics evaluated on $2048$ unlabeled collocation points). Traditional closed-form RMSE is $0.225$ (test) and $0.081$ (extrapolation).],
) <tbl-ablation>

The ablation resolves four mechanistic insights (@fig-ablation):
1. _Consistency regularizer, not accuracy booster:_ With noiseless deterministic labels, statistical RMSE scales as a power law of $n$ ($0.53 -> 0.082$ decades), surpassing the closed-form baseline at $n >= 54$. Adding physics constraints imposes simplified surrogate relations (hotspot steady balance, network-evaluated CMB scaling) against exact finite-difference/rainflow labels, adding a slight $0.017$ decade bias at $n = 160$ in exchange for order-of-magnitude consistency gains: Miner violations drop from $28.4$--$44.7\%$ (ANN) to $3.1$--$5.2\%$ (PINN) and CM residuals fall 15--47×. This guarantees internal self-consistency when coupling surrogate predictions to downstream gradient or constrained optimizers.
2. _Pareto physics multiplier $lambda = 1$:_ Sweeping the global physics weight multiplier $lambda$ (@fig-ablation(e)--(f)) reveals a sharp optimum at $lambda = 1$: at $n = 160$, $lambda = 1$ cuts Miner violations from $27\%$ to $3.0\%$ and CM residuals 11× while incurring only $+0.026$ decade RMSE; at $n = 40$ and $lambda >= 3$, stiff physics gradients degrade validation MSE so early-stopping retains pre-physics warmup weights, causing violations to rebound.
3. _Orthogonal physical roles:_ Dropping single constraints at $n = 40$ (@fig-ablation(g)--(h)) selectively destroys the corresponding physical law while keeping RMSE unchanged ($0.33$--$0.36$): removing energy conservation drives energy RMS from $6.0$ to $23.7" K"$ and monotonicity violations from $3.9\%$ to $13.2\%$ (via implicit $h(v)$ coupling); removing CM jumps CM residuals from $0.04$ to $1.70$; removing Miner jumps bound violations from $5\%$ to $43\%$.

#figure(
  image("figures_paper2/fig10_pinn_parity.jpeg", width: 95%),
  caption: [Interpolation test-set parity ($n = 256$, $plus.minus 2 times$ bounds dashed): (d1) Network B PINN ($98\%$ within $plus.minus 2 times$, $R^2 = 0.994$); (d2) pure-data ANN ($100\%$, $R^2 = 0.999$); (d3) traditional closed-form semi-infinite flash model ($86\%$, $R^2 = 0.975$), showing systematic over-prediction across high-life regimes.],
) <fig-parity>

#figure(
  image("figures_paper2/fig11_physics_residuals.jpeg", width: 95%),
  caption: [Physics residuals across both networks: (f1) log-error map $|hat(g) - hat(g)_"exact"|$ for Network A at $"Bi" = 1.28$; (f2)--(f4) test-set residual histograms comparing Network B PINN vs. ANN for energy balance ($2.83$ vs. $3.27" K"$), Coffin--Manson identity (16× tighter RMS: $0.0458$ vs. $0.73$), and one-sided Miner bound ($3 times$ tighter: $0.0043$ vs. $0.0123$).],
) <fig-residuals>

#figure(
  image("figures_paper2/fig12_ablation_efficiency.jpeg", width: 92%),
  caption: [Systematic physics-loss ablation (24 + 24 + 10 fixed-seed models): (a)--(d) interpolation RMSE, extrapolation RMSE, monotonicity violation, and energy-balance RMS vs. sample size $n = 20$--$160$; (e)--(f) physics weight multiplier sweep $lambda in [0, 10]$ confirming $lambda = 1$ as the consistency--accuracy Pareto knee; (g)--(h) leave-one-out constraint ablation at $n = 40$ proving orthogonal enforcement of energy, Coffin--Manson, and Miner laws.],
) <fig-ablation>

== Global sensitivity, interaction sign flip, response verification, and UQ calibration

Saltelli/Jansen Sobol variance decomposition ($4096$ points, Case 1) establishes a strict parameter hierarchy (@fig-xai(g1)--(g2)): output power $P$ dominates $log_(10) N_p$ ($S_1 = 0.73, S_T = 0.84$), sweep frequency follows ($S_1 = 0.16, S_T = 0.27$), and coolant velocity has essentially zero direct impact on fatigue life ($S_1 = 0.0005, S_T = 0.0010$), whereas for $T_"max"$ coolant velocity contributes appreciably ($S_1 = 0.028$ vs. $0.60$ for $P$ and $0.31$ for $f$). Exact 32-coalition ($2^5$) Shapley attribution across all five inputs confirms the importance ranking $P > log_(10) f > overline(q) slash P > "crest" > v$ (@fig-xai(g3)). Strikingly, the pairwise $P times f$ Shapley interaction flips sign across the $0.5$--$0.9" MW"$ threshold (@fig-xai(g4)): at low power ($P < 0.5" MW"$), high frequency yields up to $+1.1$ decades *super-additive* gain because cycles lie in the Basquin elastic regime ($N_c prop Delta epsilon^(-10)$), amplifying frequency-driven ripple attenuation; at high power ($P > 1.2" MW"$), cycles lie in the Coffin--Manson plastic regime ($N_c prop Delta epsilon^(-1.8)$), yielding $-0.4$ decades *sub-additive* interaction.

#figure(
  image("figures_paper2/fig13_sobol_shap_explain.jpeg", width: 95%),
  caption: [Global explainability and variance attribution for Network B (Case 1): (g1) first-order ($S_1$) and total ($S_T$) Sobol indices for $log_(10) N_p$; (g2) Sobol indices for $T_"max"$; (g3) exact $2^5$ Shapley attribution ranking across all five inputs; (g4) $P times f$ Shapley interaction reversing sign from $+1.1$ decades (Basquin elastic amplification) to $-0.4$ decades (Coffin--Manson plasticity) across the transition power.],
) <fig-xai>

Direct pointwise cross-checking across 72 grid nodes in $(P, f)$ and 42 nodes in $(f, v)$ (@fig-rsm-pdp(a)--(e)) proves that Network B reproduces true numerical response-surface contours closely across $P >= 0.5" MW"$ (RMSE $0.042$ decades, max $|Delta| = 0.15$ decades; $T_"max"$ RMSE $5.8" K"$, $<= 14" K"$ below $400 degree"C"$). Only in the sparse low-power elastic corner ($P = 0.25" MW", f = 20" Hz"$), where numerical $log_(10) N_p = 5.9$ and elastic slopes reach $-7.7$, does Network B conservatively under-predict life by up to $-0.56$ decades (raising overall 72-point RMSE to $0.130$ decades). Individual Conditional Expectation (ICE) and Partial Dependence Plots (PDP) (@fig-rsm-pdp(f)--(h)) visually corroborate both the $P times f$ fanning interaction and the near-zero slope of $log_(10) N_p$ versus coolant velocity ($0.19$ decades total span; PINN and ANN PDPs agree within $0.19$ decades).

#figure(
  image("figures_paper2/fig14_response_surface_pdp.jpeg", width: 92%),
  caption: [Design-plane response-surface verification and ICE/PDP analysis (Case 1): (a)--(b) PINN contours vs. exact numerical white-dashed contours across $(P, f)$ at $v = 16" m s"^(-1)$ with $I_"pk" = 35" A"$ ($5.1" Hz"$) and $T_"max" = 300 degree"C"$ bounds; (c) 72-point error matrix ($times 100$); (d) calibrated ensemble uncertainty $sigma$ proportional to error circles; (e) 42-point $(f, v)$ slice at $1" MW"$ (RMSE $0.039$ decades); (f)--(h) 60-sample ICE/PDP curves confirming global PINN/ANN trend agreement.],
) <fig-rsm-pdp>

Uncertainty decomposition across Cases 1–6 and inputs (@fig-uq-calib(a)--(f)) reveals zero median bias and $0.044$--$0.183$ decade spread, largest in Case 2 ($0.183$) whose high heat-flux descriptor ($overline(q)/P = 439" W cm"^(-2)" MW"^(-1)$, crest $13.2$) sits on the hull edge of the training descriptor space. Because the 5-member ensemble shares identical data and architecture differing only in weight initialization, raw $plus.minus 2 sigma$ intervals cover only $71\%$ of nominal $95\%$ test points ($43\%$ at nominal $68\%$). Recalibrating strictly via a scalar multiplier $k = 2.02$ determined on the validation set restores empirical coverage to $94.9\%$ ($95\%$ nominal) and $72\%$ ($68\%$ nominal) on the test set and $99\%$ on extrapolation (@fig-uq-calib(e)), while calibrated ensemble $sigma$ correlates much more reliably with true prediction error (Spearman $rho = 0.29, p = 2 times 10^(-6)$) than normalized Euclidean input distance ($rho = 0.15$).

#figure(
  image("figures_paper2/fig15_uq_error_calib.jpeg", width: 92%),
  caption: [Error decomposition and uncertainty calibration: (a) log-life error boxplots across Cases 1--6 comparing PINN, ANN, and closed-form baseline; (b)--(d) median $|"error"|$ and IQR vs. $P$, $log_(10) f$, and $v$; (e) deep-ensemble calibration showing raw under-dispersion ($71\%$ at $95\%$) restored to $94.9\%$ via validation-set scaling $k = 2.02$; (f) error growth vs. nearest training distance ($rho = 0.15$).],
) <fig-uq-calib>

= Coolant-Velocity Optimization, Power Ceilings, and Surrogate Safeguards

== Minimum-pump-power coolant selection and surrogate-artifact resolution

Combining the $35" A"$ frequency ceiling ($f_"opt" = 5.0" Hz"$ maximizing $N_p$) with hydraulic pumping cost ($dot(W)_"pump" prop v^(2.75)$), we seek the minimum coolant velocity $v_"rec" = max(v_T, v_"knee")$ at each output power $P in [0.25, 2.00]" MW"$ (Case 1) satisfying two engineering criteria: (i) $T_"max" (P, v) <= 300 degree"C"$ ($v >= v_T$), and (ii) fatigue life within $5\%$ of the $55" m s"^(-1)$ upper bound ($log_(10) N_p (55) - log_(10) N_p (v) <= 0.0223$ decades, $v >= v_"knee"$).

#figure(
  nf_table(
    columns: (10%, 10%, 15%, 13%, 12%, 12%, 14%, 14%),
    align: (center, center, center, center, center, center, center, center),
    ([$P$ (MW)], [$f_"opt"$ (Hz)], [$v_T$ (m/s) PINN / Num.], [$v_"knee"$ (m/s) Num.], [Rec. $v_"rec"$ (m/s)], [Pump power vs. 55 m/s], [$N_p$ at $v_"rec"$ PINN / Num.], [$T_"max"$ ($degree"C"$) PINN / Num.]),
    ([0.25], [5.0], [5 / 5], [19], [19], [5%], [2.49e+03 / 4.85e+03], [93 / 99]),
    ([0.50], [5.0], [5 / 5], [16], [16], [3%], [55.3 / 50.9], [162 / 161]),
    ([0.75], [5.0], [5 / 5], [16], [16], [3%], [10.6 / 10.2], [223 / 222]),
    ([1.00], [5.0], [11 / 11], [16], [16], [3%], [4.16 / 3.97], [283 / 283]),
    ([1.25], [5.0], [Infeasible], [--], [--], [--], [--], [308 (at 55 m/s)]),
    ([1.50], [5.0], [Infeasible], [--], [--], [--], [--], [361 (at 55 m/s)]),
    ([1.75], [5.0], [Infeasible], [--], [--], [--], [--], [415 (at 55 m/s)]),
    ([2.00], [5.0], [Infeasible], [--], [--], [--], [--], [468 (at 55 m/s)]),
  ),
  caption: [Recommended optimal sweep frequency and minimum-pump-power coolant velocity $v_"rec" = max(v_T, v_"knee")$ across $0.25$--$2.00" MW"$ (Case 1, $I_"pk" <= 35" A"$, $T_"max" <= 300 degree"C"$, $<= 5\%$ relative life penalty vs. $55" m s"^(-1)$). At $P >= 1.25" MW"$, even $55" m s"^(-1)$ fails the $300 degree"C"$ wall criterion.],
) <tbl-vel-opt>

Two subtle results in @tbl-vel-opt and @fig-vel-opt require careful mechanistic explanation---one computational safeguard and one counter-intuitive physical scaling:
1. _Resolution of a spurious surrogate artifact:_ Because coolant velocity contributes only $S_1 (v) = 0.0005$ to fatigue life ($0.07$--$0.09$ decades across $5 -> 55" m s"^(-1)$), this total signal lies *below Network B's epistemic noise floor* ($tilde.op 0.10$ decades). As shown in @fig-vel-opt(h3), raw Network B predictions exhibit a weak non-physical life downturn above $25" m s"^(-1)$ ($-0.07$ decades at $1" MW"$, $+3" K"$ temperature ripple) and overestimate the $0.25" MW"$ slope by 4× ($0.41$ vs. $0.09$ decades). When an earlier unguarded optimization maximized the raw ensemble lower confidence bound without pumping cost, it latched onto that surrogate artifact and returned erratic velocities ($55, 13, 19, 19" m s"^(-1)$). By contrast, Network B predicts $T_"max" (v)$ cleanly ($S_1 (v) = 0.028$, $v_T$ matching numerical truth at $[5, 5, 5, 11]" m s"^(-1)$ within $<= 6" K"$). Accordingly, our hybrid protocol uses isotonic-projected PINN screening for $v_T$, exact numerical truth for $v_"knee"$, and direct numerical cross-checks at all recommended designs (@tbl-vel-opt).

#figure(
  nf_table(
    columns: (8%, 14%, 12%, 10%, 11%, 11%, 14%, 11%, 9%),
    align: (center, center, center, center, center, center, center, center, center),
    ([$P$ (MW)], [$T_"max"$ ($5->55$ m/s)], [$Delta epsilon_"eq"$ (%)], [$N_c$ ($5$ m/s)], [$(d log N_c) / (d log Delta epsilon)$], [$(d log N_c) / (d T)$ ($10^(-3)" K"^(-1)$)], [Gain $S$ (strain + temp.)], [$v_"knee"$ (3/5/8%)], [5% margin (pulses)]),
    ([0.25], [119 $->$ 94 ($-25" K"$)], [0.100 $->$ 0.099], [1.6e7], [$-7.7$], [2.36], [$0.033 + 0.061 = 0.094$], [26 / *19* / 13], [254]),
    ([0.50], [198 $->$ 147 ($-51" K"$)], [0.217 $->$ 0.213], [1.8e5], [$-3.8$], [0.89], [$0.030 + 0.046 = 0.077$], [23 / *16* / 11], [2.67]),
    ([0.75], [278 $->$ 201 ($-77" K"$)], [0.342 $->$ 0.333], [3.6e4], [$-2.8$], [0.53], [$0.032 + 0.041 = 0.073$], [22 / *16* / 10], [0.533]),
    ([1.00], [357 $->$ 254 ($-103" K"$)], [0.473 $->$ 0.458], [1.4e4], [$-2.5$], [0.38], [$0.036 + 0.040 = 0.075$], [23 / *16* / 11], [0.209]),
  ),
  caption: [Exact physical decomposition explaining why the relative $5\%$ life-saturation knee $v_"knee"$ decreases slightly from $19" m s"^(-1)$ ($0.25" MW"$) to $16" m s"^(-1)$ ($0.5$--$1.0" MW"$) across Case 1 ($f = 5.01" Hz"$): elastic Basquin slope ($-7.7$) and material-softening temperature sensitivity (6× larger at $0.25" MW"$) amplify small temperature reductions into a larger logarithmic gain $S = 0.094$ decades.],
) <tbl-vknee-decomp>

2. _Why $v_"rec"$ drops from $19$ to $16" m s"^(-1)$ between $0.25$ and $0.5$--$1.0" MW"$:_ @tbl-vknee-decomp proves this subtle drop is mathematically genuine under a *relative* $5\%$ penalty ($0.0223$ decades) rather than an optimizer bug: because $h(v)$ enters identically through $overline(q) dot Delta(1/h)$, the normalized gain shape $g(v) = [log_(10) N_p (v) - log_(10) N_p (5)] / S$ at $16" m s"^(-1)$ is invariant at $0.716$--$0.718$ across all powers. At $0.25" MW"$, however, cycles sit deep in the elastic Basquin regime ($N_c approx 1.6 times 10^7 >> N_t$), boosting total log-life sensitivity $d log N_c slash d T$ by 6× ($2.36$ vs. $0.38 times 10^(-3)" K"^(-1)$) and inflating total gain $S = 0.094$ decades despite a modest $25" K"$ cooling drop—pushing $v_"knee"$ right from $16$ to $19" m s"^(-1)$ regardless of tolerance ($26$ vs. $22$--$23$ at $3\%$; $13$ vs. $10$--$11$ at $8\%$). Engineering practice should therefore apply *temperature-constrained plus absolute-life-floor sizing*: at $0.25" MW"$, $v = 5" m s"^(-1)$ already delivers $>4000$ pulses ($T_"max" = 119 degree"C"$), whereas true cooling demand $v_T$ escalates monotonically with power ($5 -> 11" m s"^(-1)$ at $1" MW"$ and $>55" m s"^(-1)$ above $1.25" MW"$).

#figure(
  image("figures_paper2/fig16_velocity_selection.jpeg", width: 95%),
  caption: [Extrapolation check, uncertainty screening, and velocity selection: (h1) out-of-domain extrapolation ($P = 2$--$2.5" MW"$, $f = 100$--$150" Hz"$, $v = 55$--$65" m s"^(-1)$); (h2) ensemble $sigma$ vs. $|"error"|$ (raw $2 sigma$ coverage $72\%$); (h3) $1" MW", 5" Hz"$ Case 1 velocity scan contrasting smooth numerical curves against Network B's spurious $v > 25" m s"^(-1)$ rolloff; (h4) feasible minimum-pump-power trajectory $v_"rec" (P)$ showing $3$--$5\%$ pump power at $16$--$19" m s"^(-1)$ and thermal infeasibility ($T_"max" > 300 degree"C"$) at $P >= 1.25" MW"$.],
) <fig-vel-opt>

== Six-case thermal power limits, design margins, and reproducibility

Applying Network B across all six dynamic coil configurations at their design frequencies and optimal coolant flow $v = 16" m s"^(-1)$ (@fig-case-limits and @tbl-ceilings) establishes the combined electromagnetic--thermomechanical operating envelope of the $0.69" m"$ collector:
- For Cases 1, 3, 4, 5, 6 ($5" Hz"$), PINN predictions match numerical life within $<= 0.07$ decades ($<= 18\%$) and $T_"max"$ within $<= 7" K"$ across all $P >= 0.5" MW"$ (@fig-case-limits(d)). Imposing the steady material ceiling $T_"max" <= 300 degree"C"$ limits continuous operation to *$P_"max" (300 degree"C") = 1.03$--$1.09" MW"$* across all five healthy/four-coil modes (PINN vs. numerical agreement within $0.008" MW"$ or $<= 1\%$).
- For the C1--C3 fault mode (Case 2, $2" Hz"$), elevated mean flux ($439" W cm"^(-2)" MW"^(-1)$) steepens the wall temperature slope 1.7× ($410$ vs. $238$--$252" K MW"^(-1)$), restricting steady $T_"max" <= 300 degree"C"$ operation to *$0.635" MW"$* (PINN $0.667" MW"$, $+5\%$ boundary offset) and reaching $450 degree"C"$ at $1" MW"$.

#figure(
  image("figures_paper2/fig17_case_power_limits.jpeg", width: 95%),
  caption: [Multi-case engineering envelope at $v = 16" m s"^(-1)$ across Cases 1--6 (each at its design sweep frequency): (a) $log_(10) N_p (P)$ showing calibrated $plus.minus 2 sigma$ bands vs. exact numerical circles; (b) $T_"max" (P)$ vs. $300 degree"C"$ limit (Case 2 slope 1.7× steeper); (c) thermal power ceiling $P(T_"max" = 300 degree"C")$ matching numerical limits within $1\%$ ($5\%$ for Case 2); (d) per-case prediction residuals confirming $<= 0.07$ decade fidelity for $P >= 0.5" MW"$ and conservative low-power under-prediction at $0.25" MW"$.],
) <fig-case-limits>

#figure(
  nf_table(
    columns: (17%, 14%, 16%, 16%, 16%, 21%),
    align: (left, center, center, center, center, left),
    ([Coil case], [Sweep $f$ (Hz)], [EM ceiling $q_"max" <= 450$ (MW)], [Thermal ceiling $T_"max" <= 300 degree"C"$ (MW)], [Fatigue ceiling $N_p >= 10$ (MW)], [Dominant limiting mechanism]),
    ([Case 1 (C1--C5)], [5], [1.56], [1.07], [0.76], [Turnaround fatigue ($175, 580" mm"$)]),
    ([Case 2 (C1--C3)], [2], [1.02], [0.635], [0.51], [Reduced span $C = 41.5\%$, $2" Hz"$ ripple]),
    ([Case 3 (C2--C4)], [5], [1.45], [1.04], [0.75], [Turnaround fatigue + C4 $plus.minus 75" V"$]),
    ([Case 4 (C3--C5)], [5], [1.39], [1.09], [0.79], [Highest 1 MW life ($4.98$ pulses)]),
    ([Case 5 (C1--C4)], [5], [1.57], [1.08], [0.77], [Turnaround fatigue + C4 $plus.minus 75" V"$]),
    ([Case 6 (C2--C5)], [5], [1.50], [1.05], [0.76], [Turnaround fatigue]),
  ),
  caption: [Unified electromagnetic, steady-thermal ($v = 16" m s"^(-1)$), and $800" s"$ low-cycle fatigue operating power ceilings across Cases 1--6, showing that fatigue crack initiation ($N_p >= 10$) constrains $1" MW"$ CW durability before either steady $T_"max"$ or $450" W cm"^(-2)$ heat flux is breached.],
) <tbl-ceilings>

== Methodological boundaries and bit-exact reproducibility

To ensure trustworthy deployment in gyrotron engineering design, five methodological boundaries must remain explicit:
1. _Verified surrogate domain:_ Network B is directly trustworthy across $P >= 0.5" MW"$, $f in [1, 100]" Hz"$, and $v in [5, 55]" m s"^(-1)$ (excluding fine velocity gradients), where $log_(10) N_p$ error stays $<= 0.15$ decades and $T_"max"$ error stays $<= 14" K"$. Low-power points ($P <= 0.3" MW"$) and descriptor-hull cases (Case 2) trigger elevated calibrated $2.02 sigma$ uncertainty and should be cross-checked directly against the numerical solver.
2. _High-frequency eddy isolation:_ Network B uses frequency-scaled 1 MW waveforms, giving an idealized upper bound above $5" Hz"$ ($35" A"$ cap); realistic $>5" Hz"$ current-limited profiles must re-solve EC-FIDE including $abs(H(f))^(-1)$ attenuation (@tbl-freq).
3. _Conservative 1-D radial abstraction & secondary-electron margin:_ By omitting 2-D axial conduction (@fig-2dfv-pinn) and downstream secondary-electron mirror-force redistribution ($10$--$17\%$ peak heat-flux relief [4]), 1-D radial temperature and fatigue calculations maintain a built-in conservative margin at turnaround hotspots ($tilde.op 28" K"$ in $T_"max"$).
4. _Constitutive fatigue scope:_ Life predictions reflect literature annealed OFHC CMB curves without mean-stress/ratcheting or high-temperature creep--fatigue hold interactions ($>200 degree"C"$ for $800" s"$), making relative comparisons (3--4× gain over SIN/TRI) firm while absolute cycle counts carry 2--3× scatter pending coupon tests [13, 34].
5. _Bit-exact reproducibility:_ All stochastic streams (Halton 4-D beam seeding 20261116, Sobol training/collocation seeds 1234--1243, ensemble 1335--1339, Saltelli 4242) are isolated PCG64/MT19937 generators locked under single-threaded OpenBLAS/Numba control (`PYTHONHASHSEED = 0`), verified via SHA-256 tensor/figure hashing (26/26 data archives and 40/40 figures bit-identical across independent clean runs).

= Conclusion

We developed and audited a coupled thermomechanical low-cycle fatigue and dual-network physics-informed neural operator framework for a 170 GHz / 1 MW CW gyrotron collector under EC-FIDE + ILC dynamic sweeping, yielding five principal conclusions:
1. _Time-averaged heat flux vs. turnaround LCF:_ Even when EC-FIDE maintains 2-D time-averaged fluxes safely at $286.5$--$318.3" W cm"^(-2)$, instantaneous turnaround spikes ($4500$--$5800" W cm"^(-2)$ at $1" MW"$) drive equibiaxial Masing ripples of $141$--$156" K"$ ($301" K"$ in Case 2 at $2" Hz"$), limiting annealed OFHC copper crack initiation to $3.60$--$4.98$ pulses ($1.87$ pulses in Case 2) over $800" s"$ CW shots---still 3--4× superior to SIN ($1.13$) and TRI ($1.44$). Durable $>10^3$-pulse $1" MW"$ operation requires footprint/azimuthal dispersion or higher-strength CuCrZr/Glidcop/tungsten-armored walls rather than higher sweep frequency or coolant velocity alone.
2. _Frequency--cooling decoupling:_ Raising sweep frequency cuts $Delta T_"pp" prop f^(-0.47)$ and minimizes $T_"max"$ at $252 degree"C"$ near $20" Hz"$ ($N_p prop f^(0.24) = 7.12$), but $I_"pk" <= 35" A"$ hardware limits cap feasible operation near $5" Hz"$. Coolant velocity alters only $T_"mean"$ ($356 -> 255 degree"C"$ over $5 -> 55" m s"^(-1)$) without damping $Delta T_"pp"$, saturating fatigue life near $16" m s"^(-1)$ ($S_1 (v) = 0.0005$).
3. _Dual-network PINN performance & ablation truth:_ Label-free Network A matches analytical harmonic surface impedance within $<0.1\%$ and surface temperature within $<0.24" K"$ at $5" Hz"$ ($33.9" K"$ conservative margin vs. 2-D FV axial conduction). On noiseless deterministic labels ($n >= 54$), Network B physics terms serve as consistency regularizers rather than accuracy enhancers ($R^2 = 0.9944$ vs. ANN $0.9985$), slashing Miner-bound violations 9× ($3.1\%$ vs. $28.4\%$) and Coffin--Manson residuals 16× ($0.046$ vs. $0.730$) and dramatically beating closed-form flash estimates ($T_"max"$ $R^2 = 0.730$).
4. _Explainability & calibrated uncertainty:_ Saltelli Sobol indices ($S_1 (P, f, v) = [0.73, 0.16, 0.0005]$) and exact Shapley interactions expose a $P times f$ sign flip ($+1.1 -> -0.4$ decades) across the Basquin--Coffin transition ($N_t approx 3.9 times 10^4$), while validation-set scaling ($k = 2.02$) restores $94.9\%$ ensemble uncertainty coverage.
5. _Coolant optimization & engineering power ceilings:_ Minimizing Blasius pumping power under $T_"max" <= 300 degree"C"$ and $<= 5\%$ relative life loss selects $v_"rec" = 16" m s"^(-1)$ ($0.5$--$1.0" MW"$, $3\%$ pump power) and $19" m s"^(-1)$ ($0.25" MW"$, elastic-regime gain amplification), establishing unified thermal ceilings of $1.03$--$1.09" MW"$ across Cases 1, 3--6 and $0.635" MW"$ in Case 2, strictly enforced via hybrid PINN temperature screening and numerical life verification.

#heading(level: 1, numbering: none)[References]
#nf_refs((
  [Thumm M, Denisov G G, Sakamoto K _et al_ 2019 _Nucl. Fusion_ *59* 073001],
  [Thumm M 2025 _J. Infrared Millim. Terahertz Waves_ *46* 30],
  [Ives R L, Read M, Neilson J _et al_ 2026 _Fusion Sci. Technol._ *82* 561--571],
  [Research Team 2026 Eddy-current pre-compensated flux-inverse dwell-equalized magnetic sweeping and multi-generation secondary-electron energy partition in a 170 GHz/1 MW fusion gyrotron collector (companion paper)],
  [Zhang Y, Zeng X, Bai M _et al_ 2022 _Electronics_ *11* 1279],
  [Illy S, Piosczyk B, Gantenbein G _et al_ 2018 _43rd Int. Conf. Infrared Millimeter Terahertz Waves (IRMMW-THz)_ (Nagoya: IEEE) pp 1--2],
  [Baxi C, Callis R, Gorelov I _et al_ 2007 _Fusion Eng. Des._ *82* 731--735],
  [Savoldi L, Bertani C, Cau F _et al_ 2015 _Fusion Eng. Des._ *100* 112--119],
  [Illy S, Kern S, Pagonakis I G _et al_ 2013 _IEEE Trans. Plasma Sci._ *41* 2742--2747],
  [Dubray J, Alberti S, Fasel D _et al_ 2023 _Fusion Eng. Des._ *188* 113410],
  [Illy S, Pagonakis I and Vaccaro A 2013 _38th Int. Conf. Infrared Millimeter Terahertz Waves (IRMMW-THz)_ pp 1--2],
  [Fatemi A and Shamsaei N 2011 _Int. J. Fatigue_ *33* 948--958],
  [Lim C, Kim K and Seong J 2009 _Int. J. Fatigue_ *31* 501--507],
  [Aicheler M, Sgobba S, Arnau-Izquierdo G _et al_ 2011 _Int. J. Fatigue_ *33* 396--402],
  [Raissi M, Perdikaris P and Karniadakis G E 2019 _J. Comput. Phys._ *378* 686--707],
  [Karniadakis G E, Kevrekidis I G, Lu L _et al_ 2021 _Nat. Rev. Phys._ *3* 422--440],
  [Cai S, Wang Z, Wang S _et al_ 2021 _J. Heat Transfer_ *143* 060801],
  [Wang S, Teng Y and Perdikaris P 2021 _SIAM J. Sci. Comput._ *43* A3055--A3081],
  [Wang S, Yu X and Perdikaris P 2022 _J. Comput. Phys._ *449* 110768],
  [Haghighat E, Raissi M, Moure A _et al_ 2021 _Comput. Methods Appl. Mech. Eng._ *379* 113741],
  [Lu L, Meng X, Mao Z _et al_ 2021 _SIAM Rev._ *63* 208--228],
  [Guo G, Xu X, Guo J _et al_ 2019 _AIP Adv._ *9* 035035],
  [Sakamoto K, Kasugai A, Kajiwara K _et al_ 2009 _Nucl. Fusion_ *49* 095019],
  [Li M and Zinkle S J 2012 _Compr. Nucl. Mater._ *4* 667--690],
  [Incropera F P, DeWitt D P, Bergman T L and Lavine A S 2007 _Fundamentals of Heat and Mass Transfer_ 6th edn (Hoboken: Wiley)],
  [Tanaka T, Sugioka T, Kobayashi T _et al_ 2021 _Materials_ *14* 4237],
  [Takahashi S, Sano M, Watanabe A _et al_ 2013 _J. Synchrotron Radiat._ *20* 67--73],
  [Gnielinski V 1976 _Int. Chem. Eng._ *16* 359--368],
  [Sobol' I M 2001 _Math. Comput. Simul._ *55* 271--280],
  [Lundberg S M and Lee S-I 2017 _Adv. Neural Inf. Process. Syst._ *30* 4765--4774],
  [Ell B, Wu C, Gantenbein G _et al_ 2023 _IEEE Trans. Electron Devices_ *70* 1312--1317],
  [You J H 2015 _Nucl. Mater. Energy_ *5* 7--18],
  [Wirtz M, Linke J, Loewenhoff T _et al_ 2017 _Nucl. Mater. Energy_ *12* 148--155],
  [Zhang X C, Gong J G and Xuan F Z 2021 _Int. J. Fatigue_ *148* 106236],
))

]
