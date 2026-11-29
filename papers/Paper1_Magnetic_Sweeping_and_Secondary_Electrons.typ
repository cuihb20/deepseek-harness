#import "nf_template.typ": *

#let bf(x) = math.bold(x)
#let argmin = math.op("argmin", limits: true)

#nf_paper(
  short_title: [EC-FIDE magnetic sweeping and secondary-electron partition in a 170 GHz gyrotron collector],
  title: [Eddy-current pre-compensated flux-inverse dwell-equalized magnetic sweeping and multi-generation secondary-electron energy partition in a 170 GHz/1 MW fusion gyrotron collector],
  abstract: [
    Continuous-wave 170 GHz megawatt-class electron cyclotron resonance heating (ECRH) gyrotrons face severe inner-wall thermal loading inside single-stage depressed collectors, where the unswept spent electron beam deposits peak heat fluxes exceeding $3000" W cm"^(-2)$ on oxygen-free high-conductivity (OFHC) copper against an engineering design target of $450" W cm"^(-2)$ and a thermal-fatigue ceiling near $500" W cm"^(-2)$. Conventional transverse or vertical field sweeping waveforms (sinusoidal, triangular, trapezoidal, and amplitude-modulated) suffer from turning-point dwell spikes and eddy-current attenuation in the 10 mm thick copper wall, while empirical "advanced waveforms" lack closed-form compensation for both finite-wall skin shielding and nonlinear beam-landing sensitivity. Here we establish a coupled electromagnetic--orbit--space-charge--secondary-electron modeling framework for a five-coil coaxial dynamic axial sweeping system ($L = 0.69" m"$, $R_w = 0.175" m"$, $I_"pk" <= 35" A"$) retaining the superconducting stray field $B_0 (z) = 0.04768 exp(-3.956 z)" T"$, and introduce an Eddy-Current Pre-Compensated Flux-Inverse Dwell-Equalized (EC-FIDE) synthesis augmented by full-orbit Iterative Learning Control (ILC). A three-layer decomposition---minimum-copper-loss flux allocation, two-stage minimax--total-variation linear programming yielding a provable $256.6" W cm"^(-2)$ lower bound, and harmonic Tikhonov inverse filtering against a 552-ring axisymmetric wall circuit ($tau_1 = 35.4" ms"$ at $150 degree"C"$)---reduces the 1 MW, 5 Hz time-averaged 2-D peak heat flux from $3196" W cm"^(-2)$ (unswept) and $734$--$815" W cm"^(-2)$ (standard waveforms) to $286.5$--$318.3" W cm"^(-2)$ across full-span coil configurations and rescues the severely truncated upstream three-coil case (`Case 2`, C1--C3) from $1029" W cm"^(-2)$ to $438.9" W cm"^(-2)$ at 2 Hz. Independent 3-D CST Particle Studio tracking corroborates the five-coil landing topology, and 24-run joint Monte Carlo analysis confirms a 95th-percentile peak of $310" W cm"^(-2)$ ($q_"max" <= 316" W cm"^(-2)$) versus $782" W cm"^(-2)$ for triangular sweeping. Coupling relativistic Boris trajectories with an axisymmetric Poisson solver ($phi_"min" approx -4.1$ to $-4.6" kV"$), Furman--Pivi/Reuter--Arnal secondary-electron yields, and CASINO-like copper scattering further shows that dynamic sweeping leaves intrinsic yield parameters unchanged while confining $95.6$--$97.9\%$ of first-generation secondaries to the wall, restricting net magnetron-injection-gun (MIG)/cavity backstreaming escape to $Y_"esc" = (1.8$--$2.6) times 10^(-3)$ per primary ($87 times$ suppressed by space charge), and redistributing $31$--$40\%$ of incident beam power $+32$ to $+39" mm"$ downstream via magnetic-mirror drift, which provides a $10$--$17\%$ peak heat-flux relief ($242$--$392" W cm"^(-2)$) below primary-only conservative design bounds.
  ],
  keywords: (
    "170 GHz gyrotron",
    "depressed collector",
    "dynamic magnetic sweeping",
    "eddy-current compensation",
    "iterative learning control",
    "secondary electron emission",
    "space charge",
  ),
)[

= Introduction

High-power continuous-wave (CW) gyrotrons operating at $170" GHz"$ in high-order cavity modes such as $"TE"_(25,10)$ or $"TE"_(31,8)$ serve as primary radio-frequency sources for electron cyclotron resonance heating (ECRH) and current drive (ECCD) on ITER, W7-X, JT-60SA, EAST, and future fusion power plants [1--4]. Even when single-stage depressed-collector (SDC) energy recovery lifts total electrical efficiency from approximately $30\%$ to $50\%$, a $1" MW"$ RF output tube must still dissipate $P_"coll" approx 1" MW"$ of spent electron beam kinetic power onto its cylindrical copper collector wall [5, 6]. Without active spreading, the rapidly decaying stray field of the main superconducting magnet guides the annular beam onto a narrow axial band ($approx 35" mm"$ FWHM), generating local surface heat fluxes of $2.8$--$3.2" kW cm"^(-2)$---roughly sixfold higher than the steady thermomechanical limit of oxygen-free high-conductivity (OFHC) copper ($approx 500" W cm"^(-2)$) and well above the conventional engineering design ceiling of $450" W cm"^(-2)$ [6--8].

Axial ("vertical") and transverse magnetic sweeping coils wrapped outside the water-cooled collector jacket distribute this localized beam power across a larger wetted surface area [7, 9]. However, achieving near-uniform time-averaged power density within compact coaxial coil slots and modest solid-state power supplies ($I_"pk" <= 35" A"$) exposes three intertwined physical bottlenecks that conventional sweeping methods leave unresolved:
+ _Turning-point dwell singularities and eddy-current shielding._ Standard periodic current waveforms---sinusoidal (SIN), triangular (TRI), trapezoidal (TRAP), sawtooth (SAW), and simple amplitude- or frequency-modulated variants (AMS, LFM, MFS) [10--12]---slow down or dwell near stroke extrema and map nonlinearly onto axial beam position because the superconducting background flux $B_0 (z)$ decays exponentially along the collector. Simultaneously, the $10" mm"$ thick copper wall acts as a distributed low-pass inductive shield whose skin attenuation ($|H(5" Hz")| approx 0.60$--$0.70$) and $41$--$54 degree$ phase lag distort sharp waveform turnarounds and shrink the effective stroke [7, 8]. Even heuristic "advanced waveforms" optimized empirically [11, 13] or dual-frequency amplitude modulation [12] struggle to hold 1 MW time-averaged peak fluxes below $500$--$560" W cm"^(-2)$ under realistic eddy walls and coil current limits, while $E times B$ transverse electric sweeping introduces high-voltage feedthrough and breakdown complexity [14, 15].
+ _Guiding-center breakdown and coil-subset truncation._ In the collector expansion zone, the electron Larmor radius grows toward several millimeters while $r_L |nabla B| slash B$ reaches $O(0.1)$, breaking strict adiabatic guiding-center invariants and shifting actual landing coordinates downstream by $7$--$15" mm"$ relative to simple flux-surface intersections. Furthermore, partial coil failures or restricted coil subsets (such as upstream-only coils C1--C3) can trap the beam in a narrow upstream corridor unless inverse synthesis explicitly adapts both dwell weighting and sweep frequency.
+ _Coupled secondary-electron (SE) and backscattered-electron (BSE) cascades._ Roughly $25" keV"$ spent electrons striking copper at grazing angles ($60 degree$--$80 degree$ to the wall normal) produce total secondary plus backscattered yields near unity [16--18]. Existing collector SE studies using ESRAY or Particle-in-Cell solvers [19--21] either omit dynamic multi-coil eddy fields and self-consistent 2-D space-charge potential wells or leave unanswered two crucial operational questions: (i) whether dynamic sweeping increases net backstreaming escape toward the RF cavity, and (ii) whether re-landing secondaries create localized hot spots or redistribute energy away from turnaround peaks.

To clarify the contribution of the present work against prior art, we make an explicit *originality and scope declaration*. First, rather than deploying high-dimensional evolutionary searches (differential evolution or NSGA-II across 105+ Fourier parameters [22, 23]) or heuristic waveform shaping [11, 12], we formulate a deterministic *three-layer Eddy-Current Pre-Compensated Flux-Inverse Dwell-Equalized (EC-FIDE) synthesis coupled with full-orbit Iterative Learning Control (ILC)*. By exploiting a minimum-copper-loss flux allocation, a two-stage minimax--total-variation linear program (LP) over full-orbit footprint kernels, monotonic inverse dwell mapping, harmonic Tikhonov eddy pre-compensation via a 552-ring wall circuit, and closed-loop ILC trajectory correction, EC-FIDE attains a provable lower-bound baseline and slashes 1 MW peak fluxes to $286.5$--$318.3" W cm"^(-2)$ across all full-span coil cases while rescuing the previously infeasible three-coil `Case 2` ($1029 -> 438.9" W cm"^(-2)$). Second, we couple a four-generation Furman--Pivi/Reuter--Arnal Monte Carlo cascade and a CASINO-like screened-Rutherford/Joy--Luo copper depth-dose model with relativistic Boris full-orbit tracking and axisymmetric Poisson space charge, and identify a shift-invariant non-negative least-squares (NNLS) energy redistribution kernel $k(Delta z)$ showing that magnetic-mirror drift shifts $31$--$40\%$ of incident energy $+32$ to $+39" mm"$ downstream, lowering turnaround peak heat fluxes by $10$--$17\%$. Third, we explicitly acknowledge the *experimental data boundary*: internal collector wall thermometry, spatially resolved surface heat-flux sensors, and in-vacuum secondary-electron current probes are absent on sealed CW fusion gyrotrons, where operational diagnostics consist only of external calorimetry and whole-tube power balance. Consequently, all inner-wall heat-flux maps, eddy-current gains, and SE escape budgets reported here constitute physics-grounded numerical predictions calibrated against analytical asymptotes and independent 3-D CST Particle Studio verification rather than direct internal-wall measurements; every modeling assumption and parameter uncertainty is explicitly audited.

The remainder of this paper is organized as follows. Section 2 derives the coupled background/coil/eddy electromagnetic field model, relativistic Boris beam phase-space equations, space-charge solver, uniformity metric hierarchy, and SE/CASINO cascade physics. Section 3 details the EC-FIDE + full-orbit ILC synthesis algorithm. Section 4 benchmarks EC-FIDE against ten competing waveforms, presents component ablations, validates six coil configurations against CST Particle Studio, establishes $0.25$--$2.0" MW"$ scaling limits, and quantifies parametric and Monte Carlo robustness. Section 5 resolves SE impact kinematics, space-charge escape suppression, sub-micron copper depth-dose profiles, and the NNLS cascade heat-flux relief kernel. Sections 6 and 7 discuss engineering design rules, experimental validation pathways, and conclusions.

= Physical Apparatus, Beam Phase Space, and Coupled Modeling

== Collector geometry, baseline power balance, and source-free continuation of $B_0 (z)$

The target apparatus is a cylindrical single-stage depressed collector for a $170" GHz"$, $"TE"_(25,10)$ fusion gyrotron operating at nominal RF efficiency $eta = 50\%$ [5, 24]. Key geometric, electrical, and beam baseline specifications are summarized in @tbl-baseline. With cathode potential $-50" kV"$, body potential $+30" kV"$, and the collector held at ground ($0" V"$), electrons exiting the $80" keV"$ interaction cavity experience $30" kV"$ deceleration and strike the inner OFHC copper wall (inner radius $R_w = 0.175" m"$, axial length $L = 0.69" m"$, wall thickness $d = 10" mm"$, total cylindrical wall area $A_"wall" = 2 pi R_w L = 0.7587" m"^2$) with a mean kinetic energy of $25" keV"$ and total beam current $I_b = 40" A"$ ($P_"coll" = 1.00" MW"$ at $1.00" MW"$ RF output).

#figure(
  nf_table(
    columns: (32%, 30%, 38%),
    align: (left, left, left),
    ([Parameter], [Baseline value], [Physical basis / provenance]),
    ([RF frequency & mode], [$170" GHz"$, $"TE"_(25,10)$], [ITER/fusion ECRH baseline [2, 24]]),
    ([RF output / collector power], [$P_"out" = 1.0" MW"$ ($0.25$--$2.0" MW"$)], [$eta = 50\% arrow.r P_"coll" = P_"out"$ ($I_b = 40" A"$ @ 1 MW)]),
    ([Potentials (cathode / body / coll.)], [$-50" kV"$ / $+30" kV"$ / $0" V"$], [SDC recovery; $30" kV"$ deceleration]),
    ([Cavity / landing beam energy], [$chevron.l E_"cav" chevron.r = 55" keV"$ ($31$--$88" keV"$)], [$chevron.l E_"land" chevron.r = 25" keV"$ ($1$--$58" keV"$), $"Beta"(2.4, 3.3)$]),
    ([Pitch ratio $s^2 = p_perp^2 / p^2$], [$cal(N)(0.40, 0.12^2)$ on $[0.05, 0.85]$], [Cavity radius $R_b = 7.40 plus.minus 0.15" mm"$, $B_"cav" = 6.72" T"$]),
    ([Azimuthal asymmetry $g(phi)$], [$1 + 0.10 cos(phi - 40 degree) + 0.05 cos(2 phi - 100 degree)$], [Peak-to-mean factor $kappa_phi = 1.149$]),
    ([Collector inner radius / length], [$R_w = 0.175" m"$, $L = 0.69" m"$], [OFHC Cu ($d = 10" mm"$, $A_"wall" = 0.7587" m"^2$)]),
    ([Background stray field $B_0 (z)$], [$0.04768 exp(-3.956 z)" T"$], [$z in [0, 0.69]" m"$; $k = 3.956" m"^(-1)$]),
    ([Heat-flux design / material limit], [$<= 450" W cm"^(-2)$ / $500" W cm"^(-2)$], [Time-averaged 2-D peak $q_"max"$]),
    ([Coil current hardware envelope], [$I_"pk" <= 35" A"$, $f_"sw" = 5" Hz"$ ($2" Hz"$ Case 2)], [Four-quadrant bipolar power supply]),
  ),
  caption: [Baseline electromagnetic, geometric, and spent-beam parameters of the 170 GHz single-stage depressed collector.],
) <tbl-baseline>

A critical unit verification concerns the external superconducting stray field specified as $B_0 (z) = 0.04768 exp(-0.003956 z)" T"$. Interpreting the exponent literally in meters ($k = 0.003956" m"^(-1)$) yields a virtually flat field changing by only $0.27\%$ over $L = 0.69" m"$, keeping the beam collimated near $r approx 88" mm"$ without intersecting the collector wall. Interpreting the coefficient in millimeters gives $k = 3.956" m"^(-1)$, decaying to $6.5\%$ of its entrance value across the collector length and matching the unswept beam touchdown near $z approx 333" mm"$ [8]. Because $B_0$ originates from external magnets with zero local currents inside the collector vacuum, $nabla times bf(B)_0 = bf(0)$ and $nabla dot bf(B)_0 = 0$, permitting unique axisymmetric off-axis continuation from $f(z) = B_(0 z)(0, z) = A e^(-k z)$ ($A = 0.04768" T"$):
$ B_(0 z)(r, z) = A e^(-k z) J_0 (k r), quad B_(0 r)(r, z) = A e^(-k z) J_1 (k r), quad A_(0 phi)(r, z) = (A / k) e^(-k z) J_1 (k r), $ <eq-b0>
where $J_0$ and $J_1$ are Bessel functions of the first kind. At the collector wall ($k R_w = 0.692$), $J_0 (k R_w) = 0.883$; neglecting this $12\%$ radial drop shifts predicted touchdown locations downstream by several centimeters, making full Bessel continuation mandatory.

== Five-coil coaxial engineering design and filamentary inductance matrix

Five coaxial normal-conducting solenoids (C1--C5) of axial lengths $[0.04, 0.08, 0.07, 0.32, 0.07]" m"$ are positioned outside an $8" mm"$ water-cooling annulus and $12" mm"$ structural jacket at inner winding radius $r_"in" = 205" mm"$, separated by uniform $22.5" mm"$ inter-coil gaps and $10" mm"$ end clearances ($0.58 + 4 times 0.0225 + 2 times 0.01 = 0.69" m"$). Each winding employs round enameled copper wire (QZY-2/180, bare diameter $2.24" mm"$, insulated outer diameter $2.36" mm"$, pitch $2.40" mm"$, layer spacing $2.46" mm"$), yielding current density $J = 8.9" A mm"^(-2)$ at $I_"pk" = 35" A"$. Upstream coils C1--C3 are wound in four layers to supply sufficient pushing ampere-turns against the strong entrance field, whereas the $320" mm"$ central coil C4 and end coil C5 use two layers to restrain inductance $L prop N^2$ and terminal voltage $V prop N^2 f$ (@tbl-coils).

Every turn $m$ of radius $a_m$ at axial position $z_m$ is evaluated via exact circular-loop complete elliptic integrals $K(m_"ell")$ and $E(m_"ell")$ ($m_"ell" = 4 a_m r / [(a_m + r)^2 + zeta^2]$, $zeta = z - z_m$) rather than thin-sheet solenoid approximations:
$ A_phi (r, z) = (mu_0 I) / (pi sqrt(m_"ell")) sqrt(a_m / r) [ (1 - m_"ell"/2) K(m_"ell") - E(m_"ell") ], $ <eq-ellip-a>
$ B_z (r, z) = (mu_0 I) / (2 pi sqrt((a_m + r)^2 + zeta^2)) [ K(m_"ell") + (a_m^2 - r^2 - zeta^2) / ((a_m - r)^2 + zeta^2) E(m_"ell") ], $ <eq-ellip-bz>
$ B_r (r, z) = (mu_0 I zeta) / (2 pi r sqrt((a_m + r)^2 + zeta^2)) [ -K(m_"ell") + (a_m^2 + r^2 + zeta^2) / ((a_m - r)^2 + zeta^2) E(m_"ell") ]. $ <eq-ellip-br>
Summing turn-by-turn filament mutual inductances $M_(a b) = mu_0 sqrt(a b) [(2/sqrt(m_"ell") - sqrt(m_"ell")) K(m_"ell") - (2/sqrt(m_"ell")) E(m_"ell")]$ with single-turn self-inductance $L_0 = mu_0 a [ln(8a/rho_"w") - 7/4]$ yields the $5 times 5$ inductance matrix $bf(L)$ (@fig-coils), cross-checked within $1$--$8\%$ against Wheeler's formula $L approx mu_0 N^2 pi r_m^2 / (ell + 0.9 r_m)$. Adjacent coils couple strongly ($M_(12..45) = [2.33, 3.67, 3.70, 1.83]" mH"$, maximum coupling $k_(12) = 0.412$), skip-one couplings drop to $k = 0.04$--$0.17$, and $k_(15) = 0.016$. Coils C1--C3 lie upstream of the Case 0 hotspot ($z approx 333" mm"$) and push landing toward the entrance, whereas C4--C5 pull trajectories toward the endplate.

#figure(
  nf_table(
    columns: (20%, 15%, 16%, 16%, 17%, 16%),
    align: (left, center, center, center, center, center),
    ([Coil parameter], [C1], [C2], [C3], [C4], [C5]),
    ([Total turns $N_k$ ($n_z times n_r$)], [$60$ ($15 times 4$)], [$128$ ($32 times 4$)], [$108$ ($27 times 4$)], [$264$ ($132 times 2$)], [$54$ ($27 times 2$)]),
    ([Axial window (mm)], [$10$--$50$], [$72.5$--$152.5$], [$175$--$245$], [$267.5$--$587.5$], [$610$--$680$]),
    ([Inner / outer radius (mm)], [205 / 216.7], [205 / 216.7], [205 / 216.7], [205 / 211.8], [205 / 211.8]),
    ([Wire length (m)], [$81.5$], [$171.6$], [$145.1$], [$347.7$], [$72.7$]),
    ([Resistance $R_k (60 degree"C")$ ($Omega$)], [$0.413$], [$0.869$], [$0.735$], [$1.760$], [$0.368$]),
    ([Self-inductance $L_k$ (mH)], [$2.97$ ($2.75^*$)], [$10.78$ ($10.66^*$)], [$8.12$ ($7.88^*$)], [$23.35$ ($23.55^*$)], [$2.05$ ($1.94^*$)]),
    ([Time constant $tau_k = L_k slash R_k$ (ms)], [$7.2$], [$12.4$], [$11.1$], [$13.3$], [$5.6$]),
    ([Max MMF $N_k I_"max"$ @ 35 A (kAT)], [$2.10$], [$4.48$], [$3.78$], [$9.24$], [$1.89$]),
  ),
  caption: [Engineering winding parameters, resistances (including $2" m"$ leads), and filamentary self-inductances of the five coaxial sweeping coils.],
) <tbl-coils>
#tnote[#super[\*]Wheeler thin-solenoid check. Adjacent mutual inductances: $M_(12)=2.33$, $M_(23)=3.67$, $M_(34)=3.70$, $M_(45)=1.83" mH"$ ($k_"max" = k_(12) = 0.412$).]

#figure(
  image("figures_paper1/fig01_coil_design.jpeg", width: 78%),
  caption: [Five-coil engineering architecture and 1 MW current utilization: (a) $r$--$z$ collector wall, coolant channel, coils C1--C5, and unswept flux surface $psi_b$; (b) winding geometry summary; (c) $5 times 5$ inductance and coupling coefficient matrix $k_(i j)$; (d) peak, DC bias, and AC RMS currents across Cases 1--6 relative to the 35 A hardware ceiling.],
) <fig-coils>

== 552-ring axisymmetric wall eddy-current circuit model

Because the $10" mm"$ OFHC copper cylinder carries dynamic azimuthal shielding currents, the collector wall is discretized into $N_r times N_z = 4 times 138 = 552$ axisymmetric conductive rings of resistance $R_i = 2 pi r_i / (sigma Delta r Delta z)$, ring-to-ring mutual inductance matrix $bf(M)_("ww")$ (averaged via $2 times 2$ sub-filaments), and ring-to-coil mutual matrix $bf(M)_("wc")$. At angular harmonic $omega = n omega_0$, Faraday's law yields the complex wall current vector:
$ (bf(R)_w + j omega bf(M)_("ww")) bf(I)_w (omega) = -j omega bf(M)_("wc") (bf(N) circle.small bf(I)_c) arrow.r.double bf(I)_w (omega) = -j omega (bf(R)_w + j omega bf(M)_("ww"))^(-1) bf(M)_("wc") (bf(N) circle.small bf(I)_c), $ <eq-eddy>
yielding total wall-reflected impedance matrix $bf(Z)_w (omega) = omega^2 bf(M)_("wc")^T (bf(R)_w + j omega bf(M)_("ww"))^(-1) bf(M)_("wc")$ and total wall eddy power dissipation $P_"ed" = (1/2) sum_(n>=1) sum_i R_i |I_(w,i)(n omega_0)|^2$.

Evaluating the copper conductivity at operating wall temperature $T_"op" = 150 degree"C"$ via $sigma(T) = sigma_(20) / [1 + alpha_"Cu" (T - 20)] = 3.84 times 10^7" S m"^(-1)$ produces a dominant modal time constant $tau_1 = 35.4" ms"$. Comparing @eq-eddy against the exact analytical transfer function of an infinitely long hollow cylinder of inner/outer radii $(a, b) = (0.175, 0.185)" m"$ ($k_"sh" = sqrt(j omega mu_0 sigma)$),
$ H_"shell" (omega) = ( k_"sh" a [ (K_1 (k_"sh" a) + (k_"sh" a / 2) K_0 (k_"sh" a)) I_0 (k_"sh" b) + (I_1 (k_"sh" a) - (k_"sh" a / 2) I_0 (k_"sh" a)) K_0 (k_"sh" b) ] )^(-1), $ <eq-shell>
confirms physical consistency: at $5" Hz"$, the infinite shell yields $|H| = 0.598$ and phase $-54.7 degree$, whereas the finite-length 552-ring collector gives $|H| = 0.699$ and $-45.8 degree$ at the mid-plane of C4 due to axial flux leakage at the finite cylinder ends (@fig-eddy-tf). Crucially, wall heating shifts $sigma(T)$ strongly: between $60 degree"C"$ and $264 degree"C"$, copper conductivity falls by $41\%$, elevating the 5 Hz ring transmission $|H|$ from $0.60$ to $0.78$ (@fig-eddy-loss(f)). Applying a cold-wall conductivity model (which yielded an earlier baseline shell constant $tau_s = 42.2" ms"$ [8]) over-compensates high-frequency harmonics by $10$--$15\%$ and induces turnaround overshoot. Across $5" Hz"$ EC-FIDE operation (@fig-eddy-loss(a)--(d)), total wall eddy dissipation remains only $13.1$--$64.8" W"$ (peak areal loss $approx 140" W m"^(-2)$, $5 times 10^(-5)$ of beam flux, $<5" mK"$ wall temperature rise), confirming that eddy currents impact thermal design almost exclusively through magnetic shielding ($1 slash |H|$ current amplification above $5" Hz"$), while eddy Joule heating escalates quadratically to $877" W"$ at $20" Hz"$ and $19.2" kW"$ at $100" Hz"$ (dominated by the 264-turn C4 coil).

#figure(
  image("figures_paper1/fig02_eddy_transfer.jpeg", width: 92%),
  caption: [Axial magnetic-field frequency response ($0$--$100" Hz"$) at $r = 170" mm"$ computed from the 552-ring wall circuit model at $sigma(150 degree"C")$: (a)--(c) normalized $|B_z|$ magnitude per kAT at $z = 200, 340, 500" mm"$; (d)--(f) corresponding phase lag relative to DC, illustrating the $3$--$7" Hz"$ operating window and Case 2 far-field phase crossover.],
) <fig-eddy-tf>

#figure(
  image("figures_paper1/fig03_eddy_loss.jpeg", width: 92%),
  caption: [Wall eddy-current Joule losses and coupled temperature-conductivity effects: (a) Case 1 $4 times 138$ ring loss distribution; (b) areal eddy heat flux ($< 5" mK"$ temperature rise); (c) frequency scaling of wall eddy loss vs. coil copper loss; (d) single-coil 35 A excitation eddy map; (e) azimuthal induced $E_phi$ energy perturbation ($< 10^(-3)" eV"$); (f) conductivity temperature sensitivity of $|H(f)|$.],
) <fig-eddy-loss>

== Coupled fields, 6-D spent-beam phase space, relativistic Boris orbits, and uniformity metrics

Combining background field @eq-b0, multi-harmonic coil vacuum Green functions $g_(z,k), g_(r,k)$, and wall ring transfer coefficients $iota_(i k)(n omega_0)$ from @eq-eddy yields the full dynamic magnetic field and inductive azimuthal electric field:
$ B_z (r,z,t) = A e^(-k z) J_0 (k r) + sum_k "Re" sum_(n=0)^(N_h) tilde(c)_(k n) [ g_(z,k)(r,z) + sum_i g_(z,i)^"ring" (r,z) iota_(i k)(n omega_0) ] e^(j n omega_0 t), $ <eq-bz-tot>
$ B_r (r,z,t) = A e^(-k z) J_1 (k r) + sum_k "Re" sum_(n=0)^(N_h) tilde(c)_(k n) [ g_(r,k)(r,z) + sum_i g_(r,i)^"ring" (r,z) iota_(i k)(n omega_0) ] e^(j n omega_0 t), $ <eq-br-tot>
$ E_phi (r,z,t) = - (partial A_phi) / (partial t) = "Re" sum_(k,n) (-j n omega_0) tilde(c)_(k n) a_(phi,k)(r,z; n omega_0) e^(j n omega_0 t). $ <eq-ephi>
Because $omega_0 L / c ~ 10^(-7)$, longitudinal and radial electric fields arise quasi-statically from beam space charge satisfying the axisymmetric Poisson equation with grounded boundaries ($phi = 0$ on $r = R_w$, $z = L$, and entrance flange $r >= 120" mm"$, Neumann $partial_z phi = 0$ across the entrance aperture $r < 120" mm"$):
$ (1/r) partial_r (r partial_r phi) + partial_z^2 phi = - rho(r,z,t) / epsilon_0, quad E_r = -partial_r phi, quad E_z = -partial_z phi. $ <eq-poisson>
At each time snapshot, 800 trial macro-particles initialize the trajectory-deposited charge density $rho$ to compute $(E_r, E_z)$ via one-step Picard coupling, followed by 3000 deterministic scrambled-Halton particles integrated across the full $(bf(B), E_r, E_z, E_phi)$ fields. Verification against 8-step under-relaxed Picard iteration ($alpha_"rel" = 0.5$, residual $<0.3\%$) demonstrates that while full self-consistency deepens the potential well from $-4.2$ to $-5.8" kV"$ at 1 MW (and $-8.3$ to $-16.3" kV"$ at 2 MW), mean axial landing shifts by only $0.6" mm"$ at 1 MW and $2.6" mm"$ at 2 MW---comparable to the $2" mm"$ deposition grid---while one-step fields give conservative upper-bound SE escape rates (Section 5.3).

At the collector entrance ($z = 0$), particle coordinates $(x, y, z, gamma beta_x, gamma beta_y, gamma beta_z)$ are mapped from the $6.72" T"$ cavity ($R_b = 7.40" mm"$) by preserving magnetic flux $pi R_b^2 B_"cav" = psi(r_"gc", 0)$ ($r_"gc" approx 88" mm"$) and the adiabatic magnetic moment invariant $p_perp^2 / B = "const"$, yielding a median entrance Larmor radius $r_L = gamma m_e v_perp / (e B) = 2.1" mm"$ (unlike an unmapped baseline value of $11" mm"$ [8]; full-orbit integration from $z=0$ makes landing insensitive to initial gyrophase). Equations of motion $d(gamma m_e bf(v))/(d t) = -e(bf(E) + bf(v) times bf(B))$ are integrated using the time-reversible relativistic Boris algorithm (40 steps per gyroperiod, $Delta s <= 1" mm"$, conserving energy to $(|Delta gamma|) slash gamma < 10^(-12)$ in vacuum). Unlike guiding-center drift integration, whose smallness parameter $r_L |nabla B| slash B$ breaks down near downstream coil transitions, Boris full-orbit tracking resolves the exact $7$--$10" mm"$ median ($13$--$15" mm"$ 95th-percentile) downstream shift of wall touchdown.

Deposited power on the unfolded wall $Omega = [0, 2 pi) times [0, L]$ is binned onto $2" mm" times 7.5 degree$ cells and convolved with a $1.5" mm"$ Gaussian kernel representing radial thermal smoothing across the $10" mm"$ copper thickness. Let $overline(q)(phi, z) = T^(-1) integral_0^T q(phi, z, t) d t$. To evaluate sweeping strategies rigorously without cherry-picking metrics, we track nine complementary spatial indices:
+ _Peak 2-D time-averaged flux_ $q_"max" = max_(phi,z) overline(q)(phi, z)$ (design goal $<= 450" W cm"^(-2)$);
+ _Wetted region & coverage_ $Omega_w = \{overline(q) > 0.1 q_"max"\}$, $C = |Omega_w| slash |Omega|$, $A_"land" = C A_"wall"$;
+ _Peak factor & wetted coefficient of variation_ $"PF" = q_"max" slash chevron.l overline(q) chevron.r_(Omega_w)$, $"CV"_w = sigma_(Omega_w)(overline(q)) slash chevron.l overline(q) chevron.r_(Omega_w)$;
+ _Full-wall and wetted Gini coefficients_ $G = 1 - 2 integral_0^1 L(x) d x$ ($G_w$ evaluated exclusively over $Omega_w$ to decouple uniformity from dry area);
+ _Entropic effective area ratio_ $U_A = e^H Delta A slash A_"wall"$ where $H = -sum_i p_i ln p_i$ ($p_i = (overline(q)_i Delta A) / (sum overline(q) Delta A)$);
+ _Reachable utilization efficiency_ $eta_u = q_"ideal" / q_"max"$ where $q_"ideal" = P_"dep" / [2 pi R_w (z_"reach,hi" - z_"reach,lo")]$.
These satisfy the identity $q_"max" = "PF" dot P_"dep" / (C A_"wall")$, proving mathematically that peak heat flux can only be lowered by widening wetted coverage $C$ (bounded by coil reach and $35" A"$) or reducing peaking factor $"PF"$ (bounded by turnaround dwell dynamics and harmonic truncation).

== Secondary-electron yield, CASINO copper scattering, and cascade model

When primary electrons hit the OFHC wall at kinetic energy $E$ and angle $theta$ relative to the surface normal, true secondary emission ($<50" eV"$) follows the Furman--Pivi probabilistic copper parameterization [17] for an engineering-clean conditioned surface:
$ delta_"ts" (E, theta) = hat(delta)(theta) (s x) / (s - 1 + x^s), quad x = E / hat(E)(theta), \
  hat(delta)(theta) = 1.885 [1 + 0.66 (1 - cos^(0.8) theta)], quad hat(E)(theta) = 276.8 [1 + 0.7 (1 - cos theta)]" eV", $ <eq-sey-ts>
with $s = 1.54$. Elastic and rediffused backscattering above $2" keV"$ uses Reuter's normal-incidence correlation $eta_0 (Z=29) = -0.0254 + 0.016 Z - 1.86 times 10^(-4) Z^2 + 8.3 times 10^(-7) Z^3 = 0.302$ combined with the Arnal--Darlington angular law $eta(theta) = 0.891 (eta_0 / 0.891)^(cos theta)$, smoothly log-interpolated across $0.5$--$2" keV"$ to Furman--Pivi elastic/rediffused terms below $0.5" keV"$.

To cross-check @eq-sey-ts against microscopic solid-state transport and determine sub-micron wall energy deposition profiles ($25" nm" times 25" nm"$ grid), $N = 20000$ electrons per coil configuration (sampled by particle-number weight $w_k prop P / E_k$ from full-orbit dynamic impacts) are simulated using a CASINO-style single-scattering Monte Carlo solver [25, 26] combining Joy's screened Rutherford cross-section,
$ sigma_"el" = 5.21 times 10^(-21) (Z^2 / E^2) (4 pi) / (alpha_s (1 + alpha_s)) ( (E + 511) / (E + 1024) )^2" cm"^2, quad alpha_s = (3.4 times 10^(-3) Z^(0.67)) / E, $ <eq-ruth>
with the Joy--Luo modified Bethe stopping power ($J = (9.76 Z + 58.5 Z^(-0.19)) times 10^(-3) = 0.314" keV"$ for $Z=29$, $rho = 8.96" g cm"^(-3)$, continuous slowing-down down to a $0.5" keV"$ cutoff):
$ (d E) / (d s) = 78500 (rho Z) / (A_"Cu" E) ln ( (1.166 (E + 0.85 J)) / J ). $ <eq-joyluo>
Inside the collector vacuum, every impacting primary emits two weighted macro-particles---true secondary (weight $delta_"ts"$, energy $Gamma(2.5, 1.5" eV")$, cosine angular distribution) and backscattered (weight $eta$, energy $E dot "Beta"(8 m, 8(1-m))$ with $m = 0.60 + 0.25(1 - cos theta)$ and specular reflection probability $(1 - cos theta)/2$ at grazing angles)---which are tracked for up to $3" "mu"s"$ across $4$ generations (depositing generation 4 locally, with Russian roulette at $2\%$ weight threshold, deterministic seed $314159$). Particles crossing the entrance aperture ($z=0, r < 120" mm"$) are accelerated by the $+30" kV"$ body potential and tested against the magnetic-mirror trapping criterion $p_perp^2 B_"cav" / B(0) >= p^2$ ($B_"cav" / B(0) approx 140$). Those clearing the mirror constitute net backstreaming escape yield $Y_"esc"$; those striking the wall again define first-generation self-absorption $R_1$ and total energy closure $E_"closure" = sum (E_"wall" + E_"end" + E_"esc") / E_"prim"$.

= EC-FIDE + Full-Orbit ILC Synthesis Formulation

== Three-layer EC-FIDE decomposition and LP lower bound

Optimizing five time-varying multi-harmonic coil currents directly via evolutionary algorithms (e.g., 10 harmonics $times$ 5 coils $times$ 2 quadratures + DC = $105$ continuous variables) is ill-conditioned and provides no optimality certificate. Instead, EC-FIDE decomposes the problem into five deterministic analytical and convex steps followed by closed-loop ILC:

+ _Minimum-copper-loss flux allocation._ For any candidate target touchdown coordinate $z_t$ on a $5" mm"$ axial grid, conservation of canonical angular flux dictates $psi(R_w, z_t) = psi_b = pi R_b^2 B_"cav" = 1.156" mWb"$, where $psi = 2 pi r A_phi$. Given active coil subset $cal(S) subset.eq \{1, dots, 5\}$, static ampere-turns $N_k I_k$ are allocated by minimizing total coil ohmic dissipation subject to box limits and a strict first-intersection condition preventing premature upstream grazing:
  $ min_(I_k) sum_(k in cal(S)) (R_k / N_k^2) (N_k I_k)^2 quad "s.t." quad psi_0 (R_w, z_t) + sum_(k in cal(S)) a_k (z_t) N_k I_k = psi_b, quad |I_k| <= I_"box", quad psi(R_w, z) < psi_b (z < z_t), $ <eq-minloss>
  where $a_k (z) = 2 pi R_w A_(phi,k)(R_w, z)$ is the unit-ampere-turn coil flux. Columns where $>2\%$ of primary trajectories hit the endplate ($z = L$) are pruned, leaving the reachable axial span $[z_"reach,lo", z_"reach,hi"]$.
+ _Full-orbit footprint Green matrix & two-stage minimax--TV LP._ At each surviving target $z_m$, relativistic Boris + space-charge tracking generates the exact axial footprint density kernel $K_(i m) = K(z_i; z_m)$. Letting $g_m >= 0$ ($sum_m g_m = 1$) denote the normalized residence fraction at target $z_m$, the time-averaged axial deposition is $q(z_i) = P_"coll" sum_m K_(i m) g_m$. Minimizing the peak flux is a globally optimal linear program:
  $ min_(g, t) t quad "s.t." quad sum_m K_(i m) g_m <= t " "forall i, quad sum_m g_m = 1, quad |g_(m+1) - g_m| <= 3 / M, quad g >= 0. $ <eq-lp1>
  On the baseline 1 MW Case 1 kernel, @eq-lp1 establishes a *provable lower bound* $t^* = 256.6" W cm"^(-2)$ for any purely axial sweeping schedule over that footprint basis. A second LP stage minimizes total variation $sum_m |g_(m+1) - g_m|$ subject to $t <= 1.03 t^*$, smoothing sharp target-to-target oscillations without sacrificing peak performance. Optimal sweep windows $[z_"lo", z_"hi"]$ are scanned over $10" mm"$ / $20" mm"$ grids subject to compensated $I_"pk" <= 34.3" A"$.
+ _Monotonic dwell inversion & harmonic truncation._ Symmetric up-and-down sweeping across normalized period $tau = t/T in [0, 1)$ inverts the cumulative dwell distribution $G(z_m) = sum_(j<=m) g_j$:
  $ z_c (tau) = G^(-1)(2 tau) quad (tau < 1/2), quad z_c (tau) = G^(-1)(2 - 2 tau) quad (tau >= 1/2), $ <eq-dwell-inv>
  yielding quasi-static target ampere-turns $N_k I_k (tau) = N_k I_k (z_c (tau))$ projected onto $N_h = 10$ Fourier harmonics with coefficients $c_(k n) = (2/T) integral_0^T N_k I_k (tau) e^(-j n omega_0 t) d t$.
+ _Tikhonov-regularized harmonic eddy pre-compensation._ For each harmonic $n >= 1$, compensated complex coil currents $tilde(bf(c))_n$ invert the 552-ring dynamic flux operator $bf(Psi)_"dyn" (n omega_0)$ across the active window $[z_"lo" - 30" mm", z_"hi" + 30" mm"]$ at $r = R_w - 5" mm"$ with copper-loss weighting $bf(W)$ and scalar damping $lambda_s = 10^(-3)$:
  $ tilde(bf(c))_n = argmin_(tilde(bf(c))_n) || bf(Psi)_"dyn" (n omega_0) tilde(bf(c))_n - bf(Psi)_"vac" bf(c)_n ||_2^2 + lambda_s^2 || bf(W)^(1/2) tilde(bf(c))_n ||_2^2. $ <eq-tikhonov>

== Closed-loop full-orbit Iterative Learning Control (ILC)

While linear eddy compensation @eq-tikhonov matches the wall magnetic flux spectrum, the nonlinear mapping $z_l (psi)$ exhibits elevated spatial sensitivity $|(d z_l) / (d psi)|$ near the downstream end where $B_0 (z)$ is weak, and $N_h = 10$ truncation introduces residual Gibbs rounding at sweep turnarounds. To suppress both errors simultaneously, we introduce full-orbit ILC equation @eq-ilc: at iteration $m$, dynamic Boris + space-charge simulation evaluates the actual mean beam landing trajectory $z_"dyn"^((m)) (t)$ over one full period, compares it against the quasi-static LP dwell trajectory $z_"des" (t) = z_c (t/T)$, and updates the spatial command before re-evaluating @eq-minloss and @eq-tikhonov:
$ z_"cmd"^((m+1))(t) = z_"cmd"^((m))(t) + gamma (z_"des" (t) - z_"dyn"^((m)) (t)), quad gamma = 0.5, $ <eq-ilc>
selecting the iteration minimizing RMS trajectory tracking error subject to $I_"pk" <= 35" A"$. Final coil currents and terminal voltages follow directly from harmonic synthesis:
$ I_k (t) = (1 / N_k) "Re" sum_(n=0)^(10) tilde(c)_(k n) e^(j n omega_0 t), quad V_k (t) = "Re" sum_(n=0)^(10) [ R_k I_(k n) + j n omega_0 sum_j L_(k j) I_(j n) + sum_j Z_(w,k j)(n omega_0) I_(j n) ] e^(j n omega_0 t). $ <eq-volt>

@tbl-elec and @fig-waveforms summarize the synthesized electrical waveforms and terminal voltage decomposition across Cases 1--6 at 1 MW. All coils exhibit bipolar AC + DC biased waveforms: upstream coils (C1--C3) carry negative DC offsets to depress entrance $B_z$ and push beam landing toward $z approx 110$--$180" mm"$, while downstream coils (C4--C5) carry positive DC biases to pull the beam toward $580" mm"$. Pre-compensated peak currents tighten toward $I_"pk" = 34.4" A"$ (Case 1 C5), staying strictly below the $35" A"$ hardware cap. Mutual-inductive coupling contributes substantial terminal voltage ($13.4, 16.6, 2.4" V"$ in Case 1 C2/C4/C5, reaching $82\%$ of C4's self-inductive voltage), and wall eddy reflection adds $4.9$--$30.7" V"$. Notably, Cases 3 and 5 push C4 peak terminal voltages to $67.0" V"$ and $68.5" V"$, exceeding a conventional $plus.minus 60" V"$ supply by $12$--$14\%$ because C4 must pull the beam downstream alone without C5; increasing turn count worsens inductive voltage ($V_L prop N$), so a $plus.minus 75" V"$ driver rating (or wider wire cross-section) is required for C4 in C5-absent fault modes.

#figure(
  nf_table(
    columns: (17%, 24%, 20%, 19%, 20%),
    align: (left, center, center, center, center),
    ([Coil case (freq.)], [Peak $I_"pk"$ C1--C5 (A)], [DC bias $I_"DC"$ (A)], [RMS $I_"rms"$ (A)], [Peak $V_"pk"$ (V) / $P_"Cu"$, $P_"ed"$ (W)]),
    ([Case 1: C1--C5 (5 Hz)], [10.7 / 27.4 / 27.0 / 15.7 / 34.4], [−0.6 / −1.4 / −2.1 / +2.8 / +2.7], [5.0 / 7.1 / 9.4 / 8.2 / 9.9], [6.8 / 36.1 / 27.1 / 32.8 / 14.6 ; 274, 55.4]),
    ([Case 2: C1--C3 (2 Hz)], [19.0 / 24.8 / 26.9 / – / –], [−3.0 / −5.9 / −6.4 / – / –], [9.1 / 10.0 / 12.2 / – / –], [8.8 / 23.5 / 23.9 / – / – ; 231, 13.1]),
    ([Case 3: C2--C4 (5 Hz)], [– / 20.5 / 28.6 / 29.6 / –], [– / −0.8 / −1.4 / +3.7 / –], [– / 5.6 / 9.1 / 10.2 / –], [– / 28.1 / 29.5 / *67.0* / – ; 271, 53.8]),
    ([Case 4: C3--C5 (5 Hz)], [– / – / 20.6 / 15.8 / 30.5], [– / – / −0.1 / +4.0 / +3.6], [– / – / 6.3 / 8.3 / 9.7], [– / – / 20.6 / 33.6 / 12.8 ; 185, 26.6]),
    ([Case 5: C1--C4 (5 Hz)], [10.1 / 27.8 / 27.3 / 30.0 / –], [−0.6 / −1.3 / −1.9 / +3.4 / –], [4.5 / 7.2 / 9.6 / 10.3 / –], [6.8 / 36.8 / 27.6 / *68.5* / – ; 306, 64.8]),
    ([Case 6: C2--C5 (5 Hz)], [– / 21.3 / 28.5 / 15.3 / 34.4], [– / −0.8 / −1.5 / +3.2 / +2.9], [– / 5.6 / 8.9 / 8.2 / 9.9], [– / 29.4 / 29.6 / 31.8 / 14.6 ; 241, 45.4]),
  ),
  caption: [Final ILC electrical characteristics across coil configurations Cases 1--6 at $1" MW"$ RF output. Bold voltages denote exceedance above a $plus.minus 60" V"$ baseline supply ($plus.minus 75" V"$ recommended for C4).],
) <tbl-elec>

#figure(
  image("figures_paper1/fig04_ecfide_waveforms.jpeg", width: 88%),
  caption: [Synthesized EC-FIDE coil drive waveforms and terminal voltage decomposition: (a)--(f) two-period currents $I_k (t)$ comparing eddy-compensated drives (solid) with uncompensated quasi-static targets (dashed) for Cases 1--6; (g)--(i) resistive, self-inductive, mutual-inductive, and eddy-wall-reflected terminal voltage components for Case 1 coils C2, C4, and C5.],
) <fig-waveforms>

= Electromagnetic Sweeping Performance, Waveform Benchmarking, and Multi-Case Feasibility

== Fair 11-waveform benchmark and component ablation

To avoid biased comparisons against unoptimized analytical profiles, EC-FIDE was benchmarked against ten competing waveforms evaluated under identical physical constraints ($1" MW"$ collector load, $5" Hz"$ frequency, $I_"pk" <= 35" A"$, 552-ring wall eddy attenuation, and independent optimal sweep-window selection per waveform [8]): sinusoidal (SIN), triangular (TRI), sawtooth (SAW), trapezoidal (TRAP), multi-frequency composite (MFS), pseudo-step square (PSS), linear frequency modulation (LFM), amplitude-modulated sine (AMS), eddy-compensated triangular (ECT), and uncompensated dwell-equalized (DEW).

#figure(
  nf_table(
    columns: (14%, 14%, 13%, 12%, 12%, 17%, 18%),
    align: (left, center, center, center, center, center, left),
    ([Waveform], [Optimal window (mm)], [$q_"max"$ ($"W cm"^(-2)$)], [Wetted CV], [Coverage $C$ (%)], [Peak factor PF], [Assessment]),
    ([SIN], [$220$--$540$], [$806$], [$0.568$], [$47$], [$2.90$], [Fails ($1.79 times$ target)]),
    ([TRI], [$220$--$540$], [$734$], [$0.559$], [$45$], [$2.56$], [Fails ($1.63 times$ target)]),
    ([SAW], [$220$--$540$], [$804$], [$0.495$], [$44$], [$2.76$], [Fails ($1.79 times$ target)]),
    ([TRAP], [$220$--$540$], [$808$], [$0.581$], [$46$], [$2.91$], [Fails ($1.80 times$ target)]),
    ([MFS], [$200$--$560$], [$592$], [$0.584$], [$52$], [$2.42$], [Fails ($1.32 times$ target)]),
    ([PSS], [$200$--$560$], [$815$], [$0.630$], [$54$], [$3.43$], [Fails ($1.81 times$ target)]),
    ([LFM], [$200$--$560$], [$632$], [$0.562$], [$53$], [$2.63$], [Fails ($1.40 times$ target)]),
    ([AMS], [$200$--$560$], [$566$], [$0.598$], [$54$], [$2.42$], [Best standard; fails]),
    ([ECT], [$140$--$600$], [$519$], [$0.519$], [$62$], [$2.54$], [Eddy comp. only; fails]),
    ([DEW], [$220$--$540$], [$514$], [$0.273$], [$45$], [$1.78$], [Dwell LP only; fails]),
    ([*EC-FIDE*], [*$160$--$580$*], [*$285$--$288^*$*], [*$0.211$*], [*$64$*], [*$1.43$*], [*Passes ($<= 450" W cm"^(-2)$)*]),
  ),
  caption: [Fair 11-waveform benchmark at $1" MW"$ and $5" Hz"$ ($I_"pk" <= 35" A"$, independently optimized windows, baseline 552-ring eddy wall [8]). Across the ten non-EC-FIDE waveforms, peak wall temperature ranges $T_(s,"max") = 408$--$538 degree"C"$ and cycle swing $Delta T_"pp" = 147$--$288" K"$ versus $264 degree"C"$ and $122" K"$ for EC-FIDE ($h = 5 times 10^4" W m"^(-2)" K"^(-1)$).],
) <tbl-11wf>
#tnote[#super[\*]EC-FIDE gives $285.0" W cm"^(-2)$ on the 11-waveform comparison grid and $287.6" W cm"^(-2)$ on the $N_h = 10$ ablation benchmark; extended-window SIN ($160$--$580" mm"$) achieves $576" W cm"^(-2)$ ($33.6" A"$) and extended-window TRI achieves $528" W cm"^(-2)$ ($32.1" A"$), confirming neither passes even with wider coils.]

As summarized in @tbl-11wf and @fig-11wf, EC-FIDE is the *sole waveform satisfying both the $450" W cm"^(-2)$ engineering target and the $500" W cm"^(-2)$ OFHC limit*, reducing $q_"max"$ by $45\%$ relative to ECT ($519" W cm"^(-2)$), $44\%$ relative to DEW ($514" W cm"^(-2)$), $50\%$ relative to AMS ($566" W cm"^(-2)$), and $65\%$ relative to SIN ($806" W cm"^(-2)$). Critically, @fig-11wf(b) reveals why both partial improvements fail: ECT widens coverage to $C = 62\%$ ($140$--$600" mm"$) via eddy pre-compensation, yet leaves high turnaround dwell peaking ($"CV" = 0.519$, $"PF" = 2.54$), whereas DEW flattens the plateau ($"CV" = 0.273$, $"PF" = 1.78$) yet suffers severe eddy shrinkage back to $C = 45\%$ ($220$--$540" mm"$). Only their joint coupling occupies the ideal bottom-right high-coverage/low-CV corner ($C = 64\%$, $"CV" = 0.211$). Even when SIN and TRI sweep windows are widened to match $160$--$580" mm"$ ($I_"pk" = 33.6$ and $32.1" A"$), their peaks only drop to $576$ and $528" W cm"^(-2)$, still failing the $500" W cm"^(-2)$ limit.

#figure(
  image("figures_paper1/fig07_11waveforms_ablation.png", width: 100%),
  caption: [Eleven-waveform benchmark and component ablation at $1" MW"$, $5" Hz"$: (a) time-averaged 2-D peak heat flux $q_"max"$ relative to the $450" W cm"^(-2)$ design target, $500" W cm"^(-2)$ material ceiling, and $256.6" W cm"^(-2)$ LP lower bound; (b) wetted coefficient of variation vs. collector coverage $C$; (c) quantitative ablation from LP lower bound ($1.00 times$) through quasi-static ($1.02 times$) and full 6-step EC-FIDE ($1.12 times$) to uncompensated DEW ($1.99 times$) and un-equalized ECT ($2.02 times$).],
) <fig-11wf>

Systematic component ablation (@tbl-ablation and @fig-11wf(c)) quantifies the exact penalty of each approximation: relative to the provable LP lower bound ($256.6" W cm"^(-2)$), imposing finite 10-harmonic truncation in the quasi-static limit ($f -> 0$) adds only $+2.1\%$ ($261.9" W cm"^(-2)$), and operating dynamically at $5" Hz"$ through the $10" mm"$ eddy wall adds another $+9.8\%$ ($287.6" W cm"^(-2)$). Negative-result diagnostics prove equally instructive: dropping the harmonic cutoff to $N_h = 5$ leaves turnaround dwell uncompensated ($381" W cm"^(-2)$), whereas pushing to $N_h = 25$ excites high-frequency inversion noise ($2810" A"$, numerical blow-up). Similarly, substituting a static-dwell ILC loop ($100\%$ overshoot at $N_h=10$) or wrong-sign derivative feedback ($kappa_d < 0$) fails to converge, confirming the necessity of $N_h = 10$, $lambda_s = 10^(-3)$, and under-relaxed full-orbit ILC ($gamma = 0.5$).

#figure(
  nf_table(
    columns: (30%, 16%, 16%, 15%, 23%),
    align: (left, center, center, center, left),
    ([Variant / ablation case], [$q_"max"$ ($"W cm"^(-2)$)], [Ratio to LP], [Peak $I_"pk"$ (A)], [Physical mechanism]),
    ([LP lower bound $t^*$ (theoretical)], [$256.6$], [$1.00 times$], [---], [Exact convex dwell limit on $K$]),
    ([Quasi-static limit ($f -> 0, N_h=10$)], [$261.9$], [$1.02 times$], [$21.5$], [Pure Gibbs rounding penalty]),
    ([*Full EC-FIDE ($5" Hz", N_h=10$)*], [*$287.6$*], [*$1.12 times$*], [*$26.5$*], [*Converged optimum*]),
    ([Remove eddy compensation (DEW)], [$510.6$], [$1.99 times$], [$21.5$], [Stroke shrinkage by eddy shielding]),
    ([Remove dwell LP (ECT)], [$519.0$], [$2.02 times$], [$26.5$], [Turnaround velocity singularities]),
    ([Reduced harmonics ($N_h = 5$)], [$381.0$], [$1.48 times$], [$24.8$], [Insufficient turnaround bandwidth]),
    ([Over-resolved ($N_h = 25$)], [Diverges], [---], [$2810$], [High-frequency Tikhonov instability]),
  ),
  caption: [Quantitative ablation of EC-FIDE synthesis modules and negative failure modes (Case 1, $1" MW"$).],
) <tbl-ablation>

== Multi-case field topology, CST verification, and uniformity hierarchy

To evaluate fault-tolerant operation when specific coils are deactivated, seven cases are analyzed: `Case 0` (unswept), `Case 1` (all C1--C5), `Case 2` (C1--C3 only, $2" Hz"$), `Case 3` (C2--C4), `Case 4` (C3--C5), `Case 5` (C1--C4), and `Case 6` (C2--C5). @fig-bz shows the dynamic $B_z (r,z)$ contours and $psi_b = 1.156" mWb"$ boundary at the instant of peak total ampere-turns. Pushing configurations (Case 1, 2, 6 at upstream turnaround) depress entrance $B_z$ via negative C1--C3 currents, expanding $psi_b$ onto the wall at $z = 120$--$200" mm"$, whereas pulling configurations (Case 3, 4, 5 at downstream turnaround) energize C4 positively ($+4.2$ to $+7.9" kAT"$) to carry the beam to $z = 520$--$550" mm"$. Independent full-tube 3-D particle tracking in CST Particle Studio from the MIG cathode through the cavity and depressed collector (@fig-cst) provides external corroboration of the axial beam envelopes across all six active coil configurations: Cases 1, 3, 5, and 6 cleanly span nearly the entire collector cylinder toward the downstream endplate, Case 4 shifts downstream without C1--C2 push, and Case 2 terminates abruptly near the collector mid-plane ($z approx 0.40" m"$) because C4--C5 are absent.

#figure(
  image("figures_paper1/fig05_bz_contours.jpeg", width: 82%),
  caption: [Instantaneous total axial magnetic field $B_z (r,z)$ contours (including $B_0$, active coils, and 552-ring eddy reaction) at peak $sum |N_k I_k|$: (a) unswept Case 0 landing near $z approx 333" mm"$; (b)--(g) Cases 1--6 illustrating upstream pushing (Cases 1, 2, 6) vs. downstream pulling (Cases 3, 4, 5) along the red flux surface $psi_b = 1.156" mWb"$.],
) <fig-bz>

#figure(
  image("figures_paper1/fig06_cst_trajectories.png", width: 100%),
  caption: [Independent 3-D CST Particle Studio full-tube trajectory verification (left to right: MIG $->$ interaction cavity $->$ grounded collector) across coil configurations Cases 1--6, confirming full-span sweeping in Cases 1, 3, 5, and 6, downstream shift in Case 4, and upstream confinement in Case 2.],
) <fig-cst>

Incorporating full-orbit ILC equation @eq-ilc and $2" Hz"$ eddy-relief sweeping unlocks a crucial improvement over uncompensated open-loop EC-FIDE (@tbl-cases and @fig-axial): while Cases 1, 3, 4, 5, and 6 all achieve $q_"max" = 286.5$--$318.3" W cm"^(-2)$ at $5" Hz"$ ($14$--$16\%$ lower azimuthally averaged peaks $249.4$--$277.1" W cm"^(-2)$ due to gun factor $kappa_phi = 1.149$), *Case 2 (C1--C3) is rescued from $1029" W cm"^(-2)$ down to $438.9" W cm"^(-2)$* ($382.1" W cm"^(-2)$ azimuthally averaged), transforming an unusable fault state into a viable $1" MW"$ regime albeit with only a $2.5\%$ margin below $450" W cm"^(-2)$. Across all six dynamic cases, @fig-axial demonstrates the characteristic flat plateau bounded by turnaround spikes ($z approx 175$ and $580" mm"$) arising from $N_h = 10$ harmonic rounding. Uniformity decomposition confirms that wetted-zone homogeneity is remarkably invariant across Cases 1--6 ($"CV"_w = 0.181$--$0.225$, $G_w = 0.090$--$0.109$, $"PF" = 1.366$--$1.485$), proving that differences in $q_"max"$ stem primarily from wetted coverage $C$ ($0.665$ in Case 1 vs. $0.415$ in Case 2). Notice also that full-wall Gini ($G = 0.397$--$0.628$) is inflated by dry end regions and should never be used alone as a plateau uniformity metric.

#figure(
  nf_table(
    columns: (13%, 8%, 13%, 14%, 10%, 11%, 10%, 10%, 11%),
    align: (left, center, center, center, center, center, center, center, center),
    ([Case], [$f$ (Hz)], [Wetted $z$ (mm)], [5/50/95% $z$ (mm)], [$C$ (%)], [$q_"max"$ 2-D ($"W cm"^(-2)$)], [Uncomp. $q_"max"$], [Baseline $q_"max"$ [8]], [PF / $"CV"_w$ / $G_w$]),
    ([Case 0], [0], [$315$--$360$], [319 / 337 / 356], [$5.9^*$], [*$3196$*], [---], [$2780$--$2812$], [---]),
    ([Case 1], [5], [$157$--$615$], [180 / 377 / 573], [$66.5$], [$293.2$], [$518$], [$293$], [1.485 / 0.210 / 0.098]),
    ([Case 2], [2], [$113$--$399$], [131 / 252 / 376], [$41.5$], [$438.9$], [$577$], [$1029$], [1.388 / 0.219 / 0.109]),
    ([Case 3], [5], [$179$--$607$], [201 / 389 / 579], [$62.3$], [$308.8$], [$494$], [$294$], [1.464 / 0.184 / 0.092]),
    ([Case 4], [5], [$229$--$619$], [253 / 416 / 581], [$56.2$], [$318.3$], [$601$], [$351$], [1.366 / 0.225 / 0.106]),
    ([Case 5], [5], [$157$--$607$], [181 / 378 / 579], [$65.5$], [$286.5$], [$507$], [$297$], [1.426 / 0.181 / 0.090]),
    ([Case 6], [5], [$177$--$617$], [201 / 389 / 575], [$63.4$], [$301.7$], [$496$], [$286$], [1.458 / 0.215 / 0.102]),
  ),
  caption: [Dynamic full-orbit deposition span, coverage, time-averaged 2-D peak heat flux, and uniformity indices at $1" MW"$ (ILC-refined vs. uncompensated and open-loop baseline [8]).],
) <tbl-cases>
#tnote[#super[\*]Approximate wetted fraction for unswept Case 0. Reachable spans $[z_"reach,lo", z_"reach,hi"]$ and utilization efficiencies $eta_u$: Case 1 $[84, 639]" mm"$ ($0.559$), Case 2 $[101, 425]" mm"$ ($0.639$), Case 3 $[104, 636]" mm"$ ($0.554$), Case 4 $[169, 639]" mm"$ ($0.608$), Case 5 $[89, 636]" mm"$ ($0.581$), Case 6 $[104, 639]" mm"$ ($0.564$).]

#figure(
  image("figures_paper1/fig08_axial_profiles.jpeg", width: 92%),
  caption: [Dynamic full-orbit axial power-density profiles at $1" MW"$ (bars: $10" mm"$ azimuthally averaged bins; orange step: hottest azimuthal slice $phi approx 40 degree$) relative to $450" W cm"^(-2)$ design and $500" W cm"^(-2)$ material thresholds, illustrating flat LP plateaus and harmonic-rounded turnaround peaks.],
) <fig-axial>

== Power scaling envelopes ($0.25$--$2.0" MW"$), capacity ceiling, and model reconciliation

To define multi-power operating curves without excessive ohmic heating at low power, a per-power synthesis law selects the minimum-copper-loss sweep window satisfying dynamic $q_"max" <= 450" W cm"^(-2)$ across $P_"out" = 0.25$--$2.00" MW"$, reverting to the widest $1" MW"$ span once $q_"max"$ hits the reachable ceiling (@tbl-power and @fig-power). Below $1.25" MW"$, Case 1 only requires $I_"pk" <= 22.9" A"$, tightening to $34.4" A"$ at $1.50" MW"$ ($435" W cm"^(-2)$). Notice an apparent non-monotonic C1 jump in Case 2 at $0.75" MW"$ ($31.2" A"$ vs. $26.9" A"$ at $1" MW"$): this is not physical non-monotonicity, but rather discrete grid selection of a lower-ohmic-loss window ($170$--$380" mm"$) shifting current from C2/C3 onto shorter C1.

Crossing the $450" W cm"^(-2)$ envelope establishes the *fundamental pure-axial sweeping power ceiling* of this $0.69" m"$ geometry: $P_"max" (450) = 1.56, 1.02, 1.45, 1.39, 1.57, 1.50" MW"$ for Cases 1--6 (consistent with $1.56, 0.39, 1.50, 1.04, 1.49, 1.53" MW"$ in the earlier non-ILC baseline [8], representing a $2.6 times$ gain for Case 2 and $+33\%$ for Case 4). Above $1.75" MW"$, even full-span sweeping saturated near $q_"max" / P approx 283" W cm"^(-2)" MW"^(-1)$ exceeds $500" W cm"^(-2)$, proving mathematically that $1.75$--$2.0" MW"$ CW operation cannot be met by axial sweeping alone and demands collector elongation or azimuthal/transverse dispersion. Differences between the updated ILC solver and the earlier baseline model (@tbl-reconcile) arise strictly from verified methodological upgrades: exact $150 degree"C"$ conductivity ($tau_1 = 35.4$ vs. $42.2" ms"$), adiabatic $2.1" mm"$ Larmor mapping, $2" Hz"$ + ILC Case 2 rescue, and per-case dynamic validation.

#figure(
  nf_table(
    columns: (10%, 11%, 11%, 11%, 11%, 11%, 11%, 11%, 13%),
    align: (left, center, center, center, center, center, center, center, center),
    ([Case], [0.25 MW], [0.50 MW], [0.75 MW], [1.00 MW], [1.25 MW], [1.50 MW], [1.75 MW], [$P_"max"@450$ (MW)]),
    ([Case 1], [217 (6.5 A)], [431 (6.6 A)], [434 (8.5 A)], [402 (12.8 A)], [418 (22.9 A)], [435 (34.4 A)], [*504* (34.4 A)], [1.56 / 1.56]),
    ([Case 2], [280 (10.2 A)], [377 (14.9 A)], [377 (31.2 A)], [442 (26.9 A)], [*555* (26.9 A)], [*667* (26.9 A)], [*769* (26.9 A)], [1.02 / 1.02]),
    ([Case 3], [218 (6.8 A)], [376 (7.2 A)], [388 (10.6 A)], [404 (13.1 A)], [408 (21.8 A)], [*459* (29.6 A)], [*533* (29.6 A)], [1.45 / 1.47]),
    ([Case 4], [281 (6.9 A)], [427 (7.9 A)], [392 (9.7 A)], [405 (12.5 A)], [410 (30.9 A)], [*482* (30.5 A)], [*560* (30.5 A)], [1.39 / 1.41]),
    ([Case 5], [215 (6.6 A)], [430 (6.6 A)], [438 (8.7 A)], [434 (12.1 A)], [422 (17.4 A)], [432 (30.0 A)], [*499* (30.0 A)], [1.57 / 1.57]),
    ([Case 6], [217 (6.4 A)], [423 (7.8 A)], [398 (9.6 A)], [403 (13.1 A)], [414 (22.3 A)], [449 (34.4 A)], [*526* (34.4 A)], [1.50 / 1.50]),
  ),
  caption: [Per-power minimum-copper-loss synthesis across $0.25$--$1.75" MW"$ ($q_"max"$ in $"W cm"^(-2)$ and peak coil current $I_"pk"$). Bold values exceed $450" W cm"^(-2)$; rightmost column shows $P_"max" (450)$ from per-power interpolation vs. fixed 1 MW linear extrapolation (at $2.00" MW"$, peaks reach $575, 875, 614, 640, 569, 599" W cm"^(-2)$).],
) <tbl-power>

#figure(
  nf_table(
    columns: (30%, 22%, 22%, 26%),
    align: (left, center, center, left),
    ([Quantity], [Updated ILC framework], [Baseline study [8]], [Physical source of difference]),
    ([Unswept Case 0 $q_"max"$ ($"W cm"^(-2)$)], [$3196$], [$2780$--$2812$], [Lower $r_L = 2.1$ vs. $11" mm"$ adiabatic mapping]),
    ([Eddy time constant $tau_1$ (ms)], [$35.4$ ($150 degree"C"$)], [$42.2$], [Elevated-temperature $sigma(T)$ conductivity]),
    ([Case 1 coil currents C1--C5 (A)], [10.7 / 27.4 / 27.0 / 15.7 / 34.4], [16.9 / 25.8 / 26.5 / 15.1 / 15.8], [3-turn vs. 4-turn/ILC push to $580" mm"$]),
    ([Case 2 $q_"max"$ / $P_"max"$], [$439" W cm"^(-2)$ / $1.02" MW"$], [$1029" W cm"^(-2)$ / $0.39" MW"$], [2 Hz sweeping + closed-loop ILC rescue]),
    ([Net SE escape $Y_"esc"$ ($times 10^(-3)$)], [$1.8$--$2.6$], [$0.6$--$0.9$], [Entrance-aperture mirror model + Poisson]),
  ),
  caption: [Transparent reconciliation between the updated EC-FIDE+ILC physics model and the earlier baseline reference [8].],
) <tbl-reconcile>

#figure(
  image("figures_paper1/fig09_power_current_bounds.jpeg", width: 92%),
  caption: [Coil peak current requirements vs. RF output power ($0.25$--$2.0" MW"$) under per-power minimum-copper-loss synthesis: solid markers satisfy $q_"max" <= 450" W cm"^(-2)$, open markers exceed $450" W cm"^(-2)$ inside shaded infeasibility zones, and stars denote minimum-peak $1" MW"$ designs.],
) <fig-power>

== Parametric OAT sensitivity and joint Monte Carlo robustness

Engineering reliability requires surviving manufacturing tolerances, power-supply gain drift, and wall-temperature excursions. One-at-a-time (OAT) perturbations across eight physical and control uncertainties (@fig-oatmc(a)--(b)) show that *wall temperature $T_w in [80, 220] degree"C"$* dominates EC-FIDE sensitivity ($280$ to $318.5" W cm"^(-2)$ relative to $289" W cm"^(-2)$ nominal) because $sigma(T)$ alters the effective eddy-wall attenuation relative to the $150 degree"C"$ calibration, whereas $plus.minus 3\%$ superconducting $B_0$ amplitude shifts add $plus.minus 6" W cm"^(-2)$ and beam flux $psi_b$, energy offset $plus.minus 4" keV"$, driver delay $0$--$2" ms"$, pitch $s^2$, and channel gain error $plus.minus 3\%$ each cause $< 4" W cm"^(-2)$ excursion. By contrast, uncompensated TRI sweeping (@fig-oatmc(b)) swings over $714$--$780" W cm"^(-2)$ across multiple coupled parameters. Under $n = 24$ joint Monte Carlo draws combining all eight uncertainty sources simultaneously (@tbl-robust and @fig-oatmc(c)), *every single EC-FIDE realization remains well below $450" W cm"^(-2)$* (mean $294.5 plus.minus 10.3" W cm"^(-2)$, range $277$--$316" W cm"^(-2)$, $q_(95) = 310" W cm"^(-2)$), leaving a $31\%$ safety margin against TRI's mean $752" W cm"^(-2)$ ($q_(95) = 782" W cm"^(-2)$).

#figure(
  nf_table(
    columns: (28%, 18%, 18%, 18%, 18%),
    align: (left, center, center, center, center),
    ([Metric ($1" MW", 5" Hz"$)], [Nominal], [MC mean $plus.minus$ SD], [MC min--max], [95th percentile $q_(95)$]),
    ([EC-FIDE $q_"max"$ ($"W cm"^(-2)$)], [$289.0$], [$294.5 plus.minus 10.3$], [$277$--$316$], [$310$]),
    ([TRI benchmark $q_"max"$ ($"W cm"^(-2)$)], [$740.0$], [$752$], [---], [$782$]),
  ),
  caption: [Joint 8-parameter Monte Carlo robustness summary ($n = 24$, simultaneous tolerances in $T_w, B_0, k, psi_b, Delta E, s^2$, driver delay, and coil gain).],
) <tbl-robust>

#figure(
  image("figures_paper1/fig10_robustness_oat_mc.png", width: 100%),
  caption: [Sensitivity and uncertainty robustness at $1" MW", 5" Hz"$: (a) EC-FIDE one-at-a-time sensitivity showing wall-temperature $sigma(T)$ dominance ($+29" W cm"^(-2)$ at $80 degree"C"$); (b) uncompensated TRI benchmark; (c) joint Monte Carlo ($n = 24$) comparison showing $100\%$ EC-FIDE compliance ($q_(95) = 310" W cm"^(-2)$ vs. $782" W cm"^(-2)$ for TRI).],
) <fig-oatmc>

= Secondary-Electron Cascade, Space-Charge Trapping, and Energy Redistribution

== Sub-micron copper stopping and impact kinematics decoupling

Using $N = 20000$ dynamic full-orbit impact draws per coil case, CASINO-style Monte Carlo trajectories (@fig-casino) verify the microscopic basis of the secondary-electron and thermal models (@tbl-casino). Because cavity RF interaction fixes the landing kinetic energy spectrum ($chevron.l E_0 chevron.r = 25.1$--$25.3" keV"$, 5--95% span $8$--$44" keV"$, $beta = v slash c = 0.18$--$0.39$), *magnetic sweeping never changes the intrinsic energy distribution*. Instead, coil configurations govern the impact angle $theta$: upstream-confined Case 2 lands closer to the entrance where $B_r$ is steep ($8$--$10" mT"$), lowering median impact angle to $theta_"med" = 62.5 degree$, whereas C1/C2-free Case 4 lands downstream in weak $B_r$ at grazing incidence $theta_"med" = 74.8 degree$.

Accordingly, number backscattering rises monotonically with grazing angle from $eta_"MC" = 0.544$ (Case 2) to $0.643$ (Case 4), agreeing with Arnal's analytical angular law within $0.001$--$0.011$ across all six cases (@fig-see-esc(c)). Across all cases, backscattered electrons carry away $81.6$--$85.6\%$ of their incident energy ($eta_E = 44.6$--$55.0\%$), leaving only *$45.0$--$55.4\%$ of primary energy directly absorbed within the sub-micron entrance patch*. Furthermore, energy deposition peaks within the top $25" nm"$ and decays exponentially with e-folding length $0.5$--$0.6" "mu"m"$, confining $90\%$ of directly absorbed energy within $z_(90) = 1.34$--$1.39" "mu"m"$ and $99\%$ of trajectories within $2.50$--$2.60" "mu"m"$ (consistent with Kanaya--Okayama ranges $R_"KO" (25" keV") = 2.14" "mu"m"$ and $R_"KO" (E_(95)) = 5.4" "mu"m"$). Because thermal diffusion across $1.39" "mu"m"$ copper requires only $tau_"diff" approx z_(90)^2 / a approx 18" ns"$---five orders of magnitude faster than the millisecond spot dwell time and $z_(90)/delta_"th" approx 5 times 10^(-4)$ relative to the $2.6" mm"$ 5 Hz thermal skin depth---treating primary deposition as a surface heat-flux boundary condition in thermomechanical analysis is exact to better than $0.1\%$.

#figure(
  nf_table(
    columns: (10%, 13%, 9%, 13%, 12%, 12%, 17%, 14%),
    align: (left, center, center, center, center, center, center, center),
    ([Case], [$chevron.l E_0 chevron.r$ (keV)], [$theta_"med"$ (#sym.degree)], [$eta_"MC"$ / $eta_"Arnal"$], [Energy BS $eta_E$ (%)], [Direct Cu abs. (%)], [$z_(50)$ / $z_(90)$ / $z_(99)$ (nm)], [$99\%$ max depth / $R_"KO"$ ($mu"m"$)]),
    ([Case 1], [$25.1$ ($9$--$44$)], [$73.3$], [0.616 / 0.624], [$52.3$], [$47.7$], [383 / 1373 / 2474], [2.55 / 2.14]),
    ([Case 2], [$25.1$ ($8$--$44$)], [$62.5$], [0.544 / 0.543], [$44.6$], [$55.4$], [402 / 1388 / 2462], [2.60 / 2.14]),
    ([Case 3], [$25.1$ ($8$--$44$)], [$71.2$], [0.612 / 0.615], [$51.4$], [$48.6$], [386 / 1382 / 2490], [2.53 / 2.13]),
    ([Case 4], [$25.2$ ($9$--$44$)], [$74.8$], [0.643 / 0.652], [$55.0$], [$45.0$], [375 / 1356 / 2545], [2.58 / 2.14]),
    ([Case 5], [$25.3$ ($9$--$44$)], [$70.7$], [0.611 / 0.609], [$51.8$], [$48.2$], [380 / 1346 / 2417], [2.50 / 2.16]),
    ([Case 6], [$25.2$ ($9$--$44$)], [$73.9$], [0.622 / 0.633], [$53.0$], [$47.0$], [383 / 1341 / 2443], [2.52 / 2.15]),
  ),
  caption: [CASINO-style screened-Rutherford / Joy--Luo copper scattering statistics ($N = 20000$ dynamic primary impacts per case, $1" MW"$). Statistical binomial uncertainty in $eta_"MC"$ is $<= 0.0035$ ($1 sigma$).],
) <tbl-casino>

#figure(
  image("figures_paper1/fig14_casino_depth_dose.jpeg", width: 88%),
  caption: [CASINO-style normalized sub-micron energy deposition density in OFHC copper ($25" nm" times 25" nm"$ grid, $N=20000$ per case at $1" MW"$): $50\%, 75\%, 90\%, 95\%$ energy-containment contours and $90\%$ depth $z_(90) = 1.34$--$1.39" "mu"m"$ confirming validity of the macroscopic surface-flux approximation.],
) <fig-casino>

Statistical field-kinematic correlation across dynamic impacts directly addresses eddy-coupling hypotheses: inductive azimuthal field $E_phi$ ($tilde.op 1" V m"^(-1)$ at $5" Hz"$) perturbs electron landing energy by at most $tilde.op 10^(-4)" eV"$ (relative shift $tilde.op 10^(-8)$), leaving SEY completely unaffected directly. Local radial magnetic field $B_r$ exhibits the strongest negative correlation with impact angle ($r = -0.77$ to $-0.88$, vs. $r = +0.67$ to $+0.88$ for $B_z$), proving that eddy currents modify SE emission solely indirectly by shifting landing position $(z, B_r/B_z)$. Because $25" keV"$ impacts sit far above the true-SE peak ($hat(E) = 277" eV"$, $beta approx 0.033$) along the descending $delta_"ts" prop E^(-0.54)$ wing, power-weighted true-SE yield averages $0.38$--$0.44$ while grazing backscattering contributes $tilde.op 60\%$ of the total first-generation yield ($delta_"tot" = 0.96$--$1.15$).

== Space-charge trapping, magnetic-mirror reflection, and net backstreaming escape

Integrating four full generations of SE and BSE macro-particles across dynamic fields (@tbl-cascade and @fig-see-esc) reveals a powerful dual confinement barrier. First, the unneutralized beam space-charge potential well ($phi_"min" = -4.11$ to $-4.59" kV"$ under one-step Picard fields, with normal electric field $|E_r| = 5$--$57" kV m"^(-1)$ pushing negative charges toward the grounded wall) pushes low-energy true secondaries directly back onto the copper surface within sub-millimeter gyro-excursions, yielding first-generation self-absorption *$R_1 = 95.62$--$97.86\%$* (lowest at $95.62\%$ in upstream-landing Case 2). Second, of the $4.4$--$6.8\%$ multi-generation weight reaching the entrance aperture ($z=0$), *$95$--$97\%$ is reflected back into the collector by the $140:1$ magnetic-mirror ratio $B_"cav"/B(0)$* after re-acceleration through $+30" kV"$.

#figure(
  nf_table(
    columns: (10%, 10%, 10%, 12%, 12%, 11%, 13%, 11%, 11%),
    align: (left, center, center, center, center, center, center, center, center),
    ([Case], [$phi_"min"$ (kV)], [Gen-1 yield], [$R_1$ (%)], [Gen-1 @ $z=0$ (%)], [Mirror refl. (%)], [$Y_"esc"$ ($times 10^(-3)$)], [Endplate (%)], [Cascade peak / prim.]),
    ([Case 1], [$-4.17$], [$1.120$], [$97.44$], [$2.87$], [$4.75$], [$2.23$], [$3.51$], [$0.827$]),
    ([Case 2], [$-4.59$], [$0.959$], [$95.62$], [$4.20$], [$6.59$], [$1.84$], [$0.07$], [$0.893$]),
    ([Case 3], [$-4.27$], [$1.084$], [$97.24$], [$2.99$], [$4.94$], [$2.57$], [$2.11$], [$0.851$]),
    ([Case 4], [$-4.11$], [$1.148$], [$97.86$], [$2.46$], [$4.23$], [$1.97$], [$3.72$], [$0.898$]),
    ([Case 5], [$-4.29$], [$1.085$], [$97.15$], [$3.09$], [$5.09$], [$2.21$], [$2.01$], [$0.867$]),
    ([Case 6], [$-4.16$], [$1.122$], [$97.58$], [$2.72$], [$4.50$], [$2.02$], [$3.61$], [$0.843$]),
  ),
  caption: [Four-generation space-charge-coupled secondary-electron cascade budget per primary electron at $1" MW"$ ($8$ snapshots $times$ $500$ primaries; energy closure $99.92$--$99.94\%$). Four independent Monte Carlo seeds on Case 1 yield $Y_"esc" = (1.81 plus.minus 0.46) times 10^(-3)$ ($approx plus.minus 25\%$ $1 sigma$ statistical uncertainty); disabling space charge elevates escape $87 times$ to $Y_"esc" = 0.195$.],
) <tbl-cascade>

The resulting net backstreaming escape rate into the RF interaction circuit is only *$Y_"esc" = (1.84$--$2.57) times 10^(-3)$ per primary electron* (corresponding to $70$--$100" mA"$ out of $40" A"$, or $tilde.op 200$--$300" W"$ backstreaming power after cavity acceleration). Four independent seeded ensembles on Case 1 establish $Y_"esc" = (1.81 plus.minus 0.46) times 10^(-3)$ ($1 sigma approx 25\%$), proving that differences among Cases 1--6 fall within statistical Monte Carlo noise rather than constituting physically separable rankings. Crucially, disabling space charge jumps Case 1 escape $87$-fold to $Y_"esc" = 0.195$, confirming space-charge depression as the dominant trapping mechanism. As RF power scales from $0.25$ to $2.0" MW"$ along fixed Case 1 sweeping (@fig-see-esc(e)), the one-step potential well deepens linearly from $-1.0$ to $-8.3" kV"$ (and relaxed self-consistent wells reach $-16.3" kV"$), monotonically driving net escape down from $(2.2 plus.minus 0.7) times 10^(-3)$ to $(1.0 plus.minus 0.2) times 10^(-3)$: higher collector beam power intrinsically strengthens secondary-electron self-confinement.

#figure(
  image("figures_paper1/fig11_see_escape_casino.jpeg", width: 92%),
  caption: [CASINO validation and net secondary-electron escape budget: (a) $25" keV"$, $theta = 70 degree$ copper Monte Carlo tracks; (b) backscattered energy spectra showing grazing quasi-elastic peaking near $E/E_0 approx 0.98$; (c) MC vs. Arnal backscattering verification ($<12\%$ difference); (d) multi-generation entrance escape and $95$--$97\%$ magnetic-mirror reflection across Cases 1--6; (e) monotonic space-charge suppression of $Y_"esc"$ across $0.25$--$2.0" MW"$; (f) Furman--Pivi + Reuter--Arnal total yield surface $delta(E, theta)$ with Case 1 impact cloud.],
) <fig-see-esc>

== Shift-invariant NNLS energy redistribution kernel and $10$--$17\%$ peak heat-flux relief

A central engineering question is whether backscattered electrons escaping their local impact cell re-deposit constructively elsewhere to create unanticipated secondary hot spots. Tracking energy generation-by-generation (@fig-se-abs(e)--(f)) demonstrates rapid geometric attenuation ($tilde.op 0.35 times$ energy per generation: $48\%, 17\%, 6\%, 2\%$ for generations 1--4, ensuring $<1\%$ truncation error beyond generation 4 and $99.92$--$99.94\%$ global energy closure). Rather than relying on noisy low-sample subtraction, we identify an axial *shift-invariant redistribution kernel $k(Delta z)$* on $10" mm"$ taps spanning $Delta z in [-150, +150]" mm"$ via weakly smoothed non-negative least squares (NNLS) fitting cascade deposition to the 4000-particle primary histogram (@fig-nnls(a)--(b)).

#figure(
  image("figures_paper1/fig12_se_selfabs.jpeg", width: 92%),
  caption: [Multi-generation self-absorption and cascade heat-flux feedback: (a) $25" keV"$ normal-incidence CASINO trajectories; (b) normalized depth-dose profiles across $10$--$40" keV"$ with Kanaya--Okayama ranges; (c) first-generation self-absorption $R_1$; (d) net axial flux modification $Delta q = q_"casc" - q_"prim"$ along hottest azimuth; (e) generation decay of particle weight and energy; (f) global $99.92$--$99.94\%$ energy balance closure.],
) <fig-se-abs>

#figure(
  image("figures_paper1/fig13_nnls_kernel_cases.jpeg", width: 92%),
  caption: [Cascade energy-redistribution kernel and resulting wall heat-flux relief at $1" MW"$: (a) NNLS-identified shift-invariant redistribution kernel $k(Delta z)$ separating local deposition ($59$--$70\%$) from downstream magnetic-mirror drift ($31$--$40\%$ centered near $+32$ to $+39" mm"$); (b) kernel convolution verification against full Case 1 Monte Carlo histogram ($2.2$--$3.3\%$ residual); (c) primary vs. cascade-relieved hottest-azimuth profiles; (d) $10$--$17\%$ peak relief lowering Cases 1--6 to $242$--$392" W cm"^(-2)$.],
) <fig-nnls>

The NNLS decomposition resolves the energy partition mechanism transparently (residual $2.2$--$3.3\%$ of peak; kernel sums $0.979$--$1.002$ matching total wall fractions within $0.7\%$): $59$--$70\%$ of incident beam energy remains within $plus.minus 5" mm"$ of impact (comprising $45$--$55\%$ direct copper absorption plus immediate short-range re-landing), while *$31$--$40\%$ is transported downstream to $+20$ through $+90" mm"$ (centroid $+32$ to $+39" mm"$)* by the magnetic-mirror force $-mu nabla B$, with an additional $5$--$10\%$ broadly scattered across $plus.minus 150" mm"$. Convolving $k(Delta z)$ with the high-statistics ($3000 times 128$) primary heat maps (@fig-se-abs(d) and @fig-nnls(c)--(d)) proves unequivocally that *secondary/backscattered redistribution does not create new hotspots; instead, it shaves $97$--$116" W cm"^(-2)$ off the narrow turnaround spikes* ($z = 129$--$251" mm"$), lowering peak hottest-azimuth heat fluxes by *$10$--$17\%$* to $242, 392, 263, 286, 248, 254" W cm"^(-2)$ across Cases 1--6 (expanding Case 2 margin from $2.5\%$ to $13\%$). The lone engineering caveat is an auxiliary downstream/entrance spillover tail ($+58$ to $+84" W cm"^(-2)$ near the downstream edge and $15$--$18" W cm"^(-2)$ across $z < 100" mm"$), well below structural copper limits yet worth shielding if low-tolerance diagnostic flanges or ceramic breaks reside near $z approx 0$ [27].

= Discussion: Model Boundaries, Validation Roadmap, and Design Rules

To ensure full engineering transparency before hardware fabrication, we contrast *model-supported conclusions* against *unverified modeling assumptions* and establish an experimental validation protocol:
+ _What is robust against modeling uncertainty:_ (i) The linear-program peak limit ($t^* = 256.6" W cm"^(-2)$) and EC-FIDE's $44$--$65\%$ advantage over SIN/TRI/DEW/ECT stem directly from convex dwell equalization and verified Maxwellian eddy dispersion; (ii) the $tilde.op 1.50$--$1.57" MW"$ pure-axial ceiling for $L = 0.69" m"$ follows topologically from $q_"max" = "PF" dot P_"coll" / (C A_"wall")$; (iii) space-charge + magnetic-mirror SE trapping ($R_1 > 95\%$) and downstream mirror-drift heat-flux smoothing hold across order-of-magnitude shifts in SE yield because backscattering depends primarily on $Z=29$ and grazing geometry.
+ _Assumptions requiring experimental calibration:_ (i) _Conditioned Furman--Pivi surface SEY ($hat(delta)_0 = 1.885$)_ assumes clean vacuum-baked OFHC copper; oxidized or carbonized surfaces shift $delta_"ts"$ by $plus.minus 30\%$ [16, 18], though $eta$ remains governed by copper atomic number; (ii) _One-step vs. converged Picard space charge_ neglects slow background neutralizing positive ions ($tilde.op 10^(-6)$--$10^(-5)" Torr"$ residual gas), which could partially shallow the $-4" kV"$ potential trap over multi-second CW operation and elevate $Y_"esc"$ toward the field-free limit if significant ion trapping occurs; (iii) _Uniform $T_"op" = 150 degree"C"$ wall conductivity_ ignores axial conductivity gradients between the hot wetted zone ($tilde.op 180$--$280 degree"C"$) and cooler ends ($tilde.op 50$--$80 degree"C"$), introducing $<= 10\%$ OAT sensitivity as verified in @fig-oatmc(a); (iv) _Smooth surface backscattering_ overestimates grazing $eta$ by a few percentage points compared to machined micro-grooves [28].
+ _Actionable design rules and experimental commissioning sequence:_ (i) Always synthesize harmonic eddy pre-compensation using the nominal hot-wall copper conductivity ($150 degree"C"$), never $20 degree"C"$ values; (ii) rate the long central coil C4 supply for $plus.minus 75" V"$ if C5-absent fault operation (`Case 3`, `Case 5`) is required; (iii) measure dynamic inner-wall transfer functions $H(omega)$ via internal pick-up search coils during cold bench assembly to calibrate $tau_1$ prior to vacuum sealing, and verify swept temperature profiles via external cooling-channel sub-channel calorimetry and segmented outer-wall thermocouples/fiber Bragg gratings during short-pulse commissioning [6, 29].

= Conclusion

We developed and cross-verified a coupled electromagnetic, full-orbit relativistic beam, space-charge, and multi-generation secondary-electron simulation architecture for a five-coil dynamic axial sweeping system on a 170 GHz / 1 MW fusion gyrotron collector, yielding five principal conclusions:
+ _EC-FIDE + ILC superiority:_ Under matched $35" A"$, $5" Hz"$, 552-ring eddy-wall constraints ($tau_1 = 35.4" ms"$ at $150 degree"C"$), EC-FIDE is the only waveform among eleven candidates satisfying $q_"max" <= 450" W cm"^(-2)$, reducing 1 MW peak heat flux by $44$--$65\%$ to $286.5$--$318.3" W cm"^(-2)$ across Cases 1, 3, 4, 5, and 6 ($"CV"_w = 0.181$--$0.225$, $C = 56.2$--$66.5\%$) while rescuing the three-coil C1--C3 fault mode (`Case 2`) from $1029" W cm"^(-2)$ to $438.9" W cm"^(-2)$ at $2" Hz"$.
+ _Independent CST and Monte Carlo verification:_ Full-tube 3-D CST Particle Studio simulations confirm axial beam envelopes for Cases 1--6, while 24-draw joint Monte Carlo analysis confirms $100\%$ compliance below $450" W cm"^(-2)$ ($q_(95) = 310" W cm"^(-2)$ vs. $782" W cm"^(-2)$ for TRI).
+ _Pure-axial sweeping capacity limit:_ Collector length ($0.69" m"$) and stray-field profile limit pure axial sweeping ($q_"max" / P >= 283" W cm"^(-2)" MW"^(-1)$) to $P_"max" approx 1.50$--$1.57" MW"$ ($1.02" MW"$ in Case 2), mandating geometric elongation or azimuthal spreading for $1.75$--$2.0" MW"$ CW operation, alongside a $plus.minus 75" V"$ rating on C4 for C5-disabled operation.
+ _Space-charge and magnetic-mirror SE trapping:_ Inductive $E_phi$ alters electron impact energy by $<10^(-3)" eV"$, leaving intrinsic SEY governed solely by grazing angles ($r = -0.77$ to $-0.88$ with $B_r$). Joint space-charge depression ($phi_"min" = -4.1$ to $-4.6" kV"$, giving $87 times$ suppression) and the $140:1$ magnetic mirror confine $95.6$--$97.9\%$ of first-generation secondaries and restrict net backstreaming escape to $(1.8$--$2.6) times 10^(-3)$ per primary ($70$--$100" mA"$).
+ _Cascade peak relief:_ CASINO copper scattering ($z_(90) = 1.34$--$1.39" "mu"m"$, $45.0$--$55.4\%$ direct absorption) and NNLS kernel identification reveal that $31$--$40\%$ of incident beam energy is carried $+32$ to $+39" mm"$ downstream by mirror-force drift, lowering turnaround peaks by $10$--$17\%$ ($242$--$392" W cm"^(-2)$) and proving that primary-only heat-flux estimates are safely conservative.

#heading(level: 1, numbering: none)[References]
#nf_refs((
  [Sakamoto K, Kasugai A, Takahashi K _et al_ 2007 _Nat. Phys._ *3* 411--414],
  [Thumm M, Denisov G G, Sakamoto K _et al_ 2019 _Nucl. Fusion_ *59* 073001],
  [Thumm M 2025 _J. Infrared Millim. Terahertz Waves_ *46* 30],
  [Ives R L, Read M, Neilson J _et al_ 2026 _Fusion Sci. Technol._ *82* 561--571],
  [Sakamoto K, Kasugai A, Kajiwara K _et al_ 2009 _Nucl. Fusion_ *49* 095019],
  [Baxi C, Callis R, Gorelov I _et al_ 2007 _Fusion Eng. Des._ *82* 731--735],
  [Schmid M, Illy S, Dammertz G _et al_ 2007 _Fusion Eng. Des._ *82* 744--750],
  [Zhang Y, Zeng X, Bai M _et al_ 2022 _Electronics_ *11* 1279],
  [Zeng X, Liu B, Feng J 2018 _J. Eng._ *2018* 682--685],
  [Savoldi L, Bertani C, Cau F _et al_ 2015 _Fusion Eng. Des._ *100* 112--119],
  [Illy S, Piosczyk B, Gantenbein G _et al_ 2018 _43rd Int. Conf. Infrared Millimeter Terahertz Waves (IRMMW-THz)_ (Nagoya: IEEE) pp 1--2],
  [Dubray J, Alberti S, Fasel D _et al_ 2023 _Fusion Eng. Des._ *188* 113410],
  [Illy S, Kern S, Pagonakis I G _et al_ 2013 _IEEE Trans. Plasma Sci._ *41* 2742--2747],
  [Ell B, Wu C, Gantenbein G _et al_ 2023 _IEEE Trans. Electron Devices_ *70* 1312--1317],
  [Wu C, Pagonakis I G, Illy S _et al_ 2018 _Phys. Plasmas_ *25* 033108],
  [Kirby R E and King F K 2001 _Nucl. Instrum. Methods Phys. Res. A_ *469* 1--12],
  [Furman M A and Pivi M T F 2002 _Phys. Rev. Spec. Top. Accel. Beams_ *5* 124404],
  [Lin Y and Joy D C 2005 _Surf. Interface Anal._ *37* 895--900],
  [Illy S and Piosczyk B 2008 _IEEE 35th Int. Conf. Plasma Sci. (ICOPS)_ (Karlsruhe: IEEE) 4591131],
  [Cauffman S, Blank M, Borchard P _et al_ 2019 _44th Int. Conf. Infrared Millimeter Terahertz Waves (IRMMW-THz)_ pp 1],
  [Cauffman S, Blank M, Borchard P _et al_ 2020 _IEEE 21st Int. Conf. Vacuum Electronics (IVEC)_ pp 189--190],
  [Storn R and Price K 1997 _J. Global Optim._ *11* 341--359],
  [Deb K, Pratap A, Agarwal S _et al_ 2002 _IEEE Trans. Evol. Comput._ *6* 182--197],
  [Han J, Liu Y, Luo F _et al_ 2025 _Rev. Sci. Instrum._ *96* 124711],
  [Reuter W 1972 _Proc. 6th Int. Conf. X-Ray Optics and Microanalysis_ (Tokyo: University of Tokyo Press) pp 121--130],
  [Dapor M 2014 _Transport of Energetic Electrons in Solids_ (Cham: Springer)],
  [Nusinovich G S 2004 _Introduction to the Physics of Gyrotrons_ (Baltimore: Johns Hopkins University Press)],
  [Ye M, He Y N, Wang R _et al_ 2014 _Acta Phys. Sin._ *63* 147901],
  [Hu L L, Huang Q L, Hu P _et al_ 2026 _High Power Laser Part. Beams_ *38* 013001],
  [Boris J P 1970 _Proc. 4th Conf. Numerical Simulation of Plasmas_ (Washington, DC: Naval Research Laboratory) pp 3--67],
  [Jackson J D 1999 _Classical Electrodynamics_ 3rd edn (New York: Wiley)],
  [Cimino R, Collins I R, Furman M A _et al_ 2004 _Phys. Rev. Lett._ *93* 014801],
  [Manuilov V N, Morozkin M V, Luksha O I _et al_ 2018 _Infrared Phys. Technol._ *91* 46--54],
  [Pagonakis I G, Hogge J P, Alberti S _et al_ 2008 _IEEE Trans. Plasma Sci._ *36* 469--480],
))

]
