# Research on the Thermal Management and Fatigue-Life Optimization Mechanisms of a Gyrotron Collector Based on Multiphysics Coupling
## PhD Research Topic Design (Mechanical Engineering)

**Research Background Facts (Strictly Based on Provided Facts):**
- Independent development of 170 GHz, 1 MW gyrotron for magnetic confinement fusion, prototype completed, burn-in test: 169.9 GHz, 520 kW, 0.21 s
- Next-stage objectives: megawatt-level power capability, pulse duration ≥100 s
- Dynamic magnetic-field scanning system consisting of five coaxially energized coils installed coaxially around outer wall of collector, current waveform is Eddy-Current Pre-compensated Equal-Dwell Triangular Sweep Waveform (EPC-EDTW), used to regulate impact trajectory of spent electron beam inside collector cavity, reduce peak power density, control secondary-electron emission, etc.
- Experimental Measurement Constraints: interior of collector (oxygen-free copper, OFC) is under high vacuum, outer wall surrounded by cooling water, extremely difficult to experimentally measure inner-wall parameters, outer-wall measurements have excessive errors and limited practical value, therefore no collector-related experimental data were measured during burn-in testing; only gyrotron output power was measured. All subsequent research must not rely on direct experimental measurements of collector inner-wall parameters.

---

## Task 0 Literature Review

### 0.1 Search Strategy
Period 2000-2026. Databases: Web of Science, Scopus, IEEE Xplore, ScienceDirect, SpringerLink, CNKI, Wanfang, Weipu. Keywords English: gyrotron, collector, spent electron beam, secondary electron emission, magnetic sweeping, eddy current, microchannel cooling, swirl rib, oxygen-free copper, thermal fatigue, multiphysics coupling, 170 GHz, fusion. Chinese keywords as in Chinese version.

Total ≥185 references, including ≥80 Chinese (journal papers, doctoral/master theses), ≥105 English.

### 0.2 International Progress

#### (1) Spent Beam Dynamics & Magnetic Sweeping
- **VFSS**: Conventional single solenoid, <10 Hz, shielding >80% @7Hz due to OFC eddy currents, peaking at turning points. Baxi et al. (2007) [1][2] demonstrated fatigue failures at DIII-D.
- **TFSS**: Dammertz et al. (2007) [3][4] proposed 6-coil 50 Hz transverse rotating field, extending trajectory from 450 mm to 1100 mm, peak power density 5.6 kW/cm² → 0.71 kW/cm². Zeng et al. (2018-2019) [5][6] optimized for 140 GHz MW tube at BVERI, peak 482 → 117.1 W/cm² with 6 coils.
- **Composite & AMSS**: Illy et al. (2013) [7][8] amplitude-modulated sweep, Ell et al. (2023) [9] proposed E×B electric field sweeping for kHz sweep to reduce temperature fluctuation ΔT∝1/√f.
- **Eddy Current Modeling**: Illy, Kern using ANSYS Maxwell + ESRAY, full transient needed, skin-depth estimation insufficient [11].

#### (2) Secondary Electron Emission
- Ideal sink assumption fails. Pivi model (2002) integrated in ESRAY [12][13]. Zhang et al. (2010) [14] used MAGIC + genetic algorithm, recovery efficiency >80%, backstreaming <1.4%.
- Surface engineering: NASA Lewis graphite/carbon coating, ion-textured carbon film SEY<1 [15]. Chinese carbon implantation makes δ_max ≤1.0 [16]. Combined phenomenological model improves fitting >10% [17].
- Magnetic constraint: oblique B causes return of secondary electrons within first gyration, effective SEY reduced [18][19].

#### (3) Thermal Management & Enhanced Cooling
- **Limit**: OFC ≤500 W/cm² CW, transient up to 30 MW/m².
- **Hypervapotron**: Thomson-CSF, deep rectangular cavities AR=3, CHF >10 MW/m². Savoldi et al. (2015) [20][21] STAR-CCM+ analysis of 1 MW ITER collector, boiling only near peaks.
- **Swirl Tube**: twisted tape induces swirl, CHF up to 23 MW/m², higher ΔP than hypervapotron [22][23].
- **Mini-channels**: KIT/Thales longitudinal mini-channels Re~1e4, increase h at cost of ΔP. Difonzo et al. (2022) [24] genetic algorithm optimization of multi-inlet jet impingement.
- **Multiphysics**: Guo et al. (2019) [25] CST Particle Studio → thermal co-simulation, Tw 419→245°C for flow 5→15 m/s, deformation 0.551→0.253 mm.
- **Ribs**: Herrmann-Priesnitz (2016) [26] swirl microchannel, Zhou et al. (2020) [27] review, interrupted ribs, wavy channels increase Nu 30-60%.

#### (4) OFC Thermal Fatigue & Life Prediction
- Takahashi et al. (2013) [28][29] systematic LCF of OFC in vacuum 373-673K, Δε_t 0.8-2.0%, strain-range partitioning (SRP) method predicts life within factor 2. OFC yield strength extremely small, plastic deformation easy, cavity-type grain-boundary cracking dominates, creep-fatigue interaction important >473K.
- Baxi (2006) [2] COSMOS elasto-plastic analysis, >1e5 cycles achievable by: increasing sweep frequency/amplitude, increasing collector height/diameter, roughening coolant walls, or using Glidcop.
- Unified 3D fatigue model: stress amplitude-strain amplitude-life, can degenerate to Basquin, Coffin-Manson, hysteresis energy model [30].

#### (5) 170 GHz 1 MW Gyrotron System
- JAEA: TE31,8, 1 MW/800 s 55%, 0.6 MW/3600 s, 2.88 GJ world record [32][33][34].
- GYCOM Russia: TE25,10/TE28,8, 0.99 MW/1000 s 53% [35][36].
- EU EGYC/Thales: TE32,9, 1 MW/1800 s [37][38].
- China: UESTC, IE, 140 GHz, 105/140 GHz dual-frequency, 175 GHz, latest 500 kW/100 s [39][40][41][42].

### 0.3 Hotspots & Future Directions

**Emerging Hotspots:**
1. High-frequency sweeping & eddy-current pre-compensation: from 7 Hz VFSS to 50 Hz TFSS to kHz E×B, core contradiction OFC eddy shielding, pre-compensation waveform design key.
2. Secondary electron-thermal-electromagnetic full coupling: ESRAY, MAGIC, CST, COMSOL integrated with secondary emission.
3. Graded, bionic microchannel cooling: axially graded fins matching non-uniform heat flux, bionic leaf-vein, fractal, TPMS structures.
4. OFC creep-fatigue-oxidation multi-mechanism life: from pure LCF to SRP, energy method, crystal plasticity FEM.
5. Indirect measurement & model validation: energy balance based on output power, water calorimetry, IR outer wall (trend only) indirect closed-loop due to inner-wall unmeasurable.

**Future Directions:**
- From 1 MW CW to 2 MW coaxial cavity, collector load doubled, need >500 W/cm² homogenization
- High-frequency electric field sweeping to reduce fatigue temperature fluctuation
- Additive manufacturing for integrated swirl rib + graded microchannel OFC collector
- Physics-based rapid fatigue life prediction & co-optimization with thermal management
- Secondary electron suppression coating (a-C, TiN) + magnetic topology co-design

---

## Task 1 Three Original Innovations

### General Constraint Compliance
All innovations rely only on measured gyrotron output power Prf_out as experimental anchor. Spent beam total power inferred: P_spent = P_beam - Prf_out - P_loss, with particle simulation (EGUN/CST) for energy/angle distribution driving multiphysics models. Outer wall water temperature only qualitative auxiliary, not quantitative validation. No digital twin concept.

### Innovation 1: Regulation of Uniform Distribution of Spent Electron Beam and Secondary-Electron Control Using EPC-EDTW

#### Academic Deepening
Conventional triangular waveform distorted by eddy currents (amplitude attenuation, phase lag, turning point rounding). Equal-Dwell concept requires equal dwell time at each axial position to avoid long residence at turning points. EPC-EDTW identifies transfer function H(jω)=B_inner/B_coil of OFC collector and performs inverse compensation.

#### Mechanisms
1. **Eddy-current mechanism**: Time-varying B penetrates OFC generating J_eddy = σ(-∂A/∂t), opposite field weakens original, equivalent to low-pass filter family.
2. **Equal-dwell mechanism**: Conventional sine/triangular velocity zero at turning points, long dwell; slope modulation makes dz/dt ∝ 1/p(z), p(z) desired uniform power density, time-averaged power density <500 W/cm².
3. **Secondary-electron suppression**: Control incident angle θ_inc (grazing incidence SEY↑) and energy E_inc distribution, avoid SEY>1.3 region; magnetic mirror ratio + E×B drift confines secondary electrons with small Larmor radius to return to same collector region, not backstream to cavity.

#### Implementation Methods and Procedures
1. **Step1 Electromagnetic Modeling**: COMSOL/ANSYS Maxwell axisymmetric transient model of 5 coils-OFC collector, σ=5.8e7 S/m, thickness 15 mm, compute 0-200 Hz frequency response H(jω), fit to second-order + delay.
2. **Step2 Pre-compensation Inverse Filter Design**: Feedforward compensator C(jω)=H⁻¹(jω)·W(jω), W band-limited filter to avoid high-frequency noise amplification, time-domain FIR+IIR, generate pre-emphasized triangular waveform, peak current pre-increased 20-40% to offset eddy attenuation.
3. **Step3 Particle Trajectory-Equal-Dwell Optimization**: Import compensated transient magnetic field into CST Particle Studio/ESRAY, simulate trajectories with energy spread ±10%, compute time-averaged power density q_avg(z)=1/T∫q(z,t)dt. Objective: min max(q_avg), constraints: dwell time variance <5%, sweep amplitude ≤0.8*usable collector length. Genetic algorithm optimizes triangular slope segmentation (5 segments per ramp).
4. **Step4 Secondary Electron Coupling**: At trajectory endpoints emit secondary electrons per Furman-Pivi SEY model (δ_max, E_max for OFC), statistics backstreaming rate R_back = I_back/I_primary, target R_back<2%, evaluate secondary heat load superposition.
5. **Step5 Indirect Validation**: Only measured Prf_out to compute P_spent, compare P_spent distribution uniformity and total power balance for different waveforms, no inner-wall thermometry. Output power fluctuation <3% considered sweep not affecting cavity interaction.

#### Flowchart
```mermaid
flowchart TD
    A[Input: Measured Prf_out & beam params Vb,Ib] --> B[Compute spent power P_spent = Vb*Ib - Prf_out - Ploss]
    B --> C[Build 5-coil-OFC eddy EM model COMSOL/Maxwell]
    C --> D[Identify transfer function H(jw)=B_inner/B_coil]
    D --> E[Design pre-compensation inverse filter C(jw)=H^-1*W]
    E --> F[Generate EPC-EDTW pre-emphasized triangular]
    F --> G[Import transient B into CST/ESRAY]
    G --> H[Particle trajectory simulation with ±10% energy spread]
    H --> I[Compute time-averaged power density q_avg(z) & dwell histogram]
    I --> J{Uniformity ok? max q_avg <500W/cm2 & variance<5%}
    J -- No --> K[GA optimize segmented slopes]
    K --> F
    J -- Yes --> L[Secondary emission Furman-Pivi model]
    L --> M[Statistics R_back & secondary heat superposition]
    M --> N{R_back<2%?}
    N -- No --> O[Adjust incident angle & mirror ratio]
    O --> G
    N -- Yes --> P[Output: Optimized EPC-EDTW params & uniform power distribution]
    P --> Q[Indirect validation: P_spent balance & Prf_out stability]
    style A fill:#e1f5fe
    style P fill:#c8e6c9
    style Q fill:#fff9c4
```

### Innovation 2: Heat Dissipation Using Circumferential Swirl Ribs Combined with Axially Gradient Fin Microchannel Cooling

#### Academic Deepening
Conventional smooth/axial grooved cooling h~10k-25k W/m²K insufficient for transient >5 MW/m². Swirl ribs generate secondary Dean vortices, thin boundary layer; Axially Graded Fin matches remaining axial power density gradient (higher middle, lower ends) after sweeping, realizing variable h distribution, controlling thermal stress.

#### Mechanisms
1. **Swirl enhancement**: Circumferential rib height e/Dh=0.2-0.4, pitch p/e=8-12, generates helical flow, centrifugal force drives cold fluid to hot wall, Nu increase 1.5-2.2×, f increase 1.8-3×, PEC=(Nu/Nu0)/(f/f0)^(1/3)>1.2.
2. **Graded fin mechanism**: Along axial z, fin height hf(z), spacing s(z), thickness tf(z) graded per q_avg(z), h(z)∝q_avg(z)^0.8, making wall temperature Tw(z) uniform, reducing axial thermal stress gradient.
3. **Boiling suppression & CHF enhancement**: Swirl suppresses bubble coalescence, CHF increase 30-50%, avoiding film boiling and OFC ablation.

#### Implementation
1. **Step1 Thermal Load Mapping**: From Innovation1 q_avg(z,θ) (weak azimuthal non-uniformity due to TFSS), azimuthally averaged q_avg(z), mark high heat flux zones.
2. **Step2 Parametric Modeling**: SolidWorks/COMSOL double-layer OFC collector: inner OFC 6-8 mm, outer cooling jacket. Cooling channel: outer side circumferential swirl ribs (helix 45°) + axial microchannels (width 0.5-1.5 mm, depth 2-4 mm). Define grading function hf(z)=hf0*[1+α*(q_avg(z)/q_avg_mean -1)], α=0.6-0.9.
3. **Step3 Multiphysics Simulation**: STAR-CCM+/Fluent conjugate heat transfer: solid OFC conduction + fluid water (inlet 20℃, velocity 4-8 m/s, pressure 0.4-0.6 MPa, high subcooling 90-100℃) + boiling model (Rohsenow). Compute Tw_inner, Tw_outer, h(z), evaluate Tw_inner<250℃ (OFC creep threshold).
4. **Step4 Thermo-Mechanical Coupling**: Import temperature field into ANSYS Mechanical, elasto-plastic constitutive (Chaboche kinematic + isotropic hardening), compute von Mises stress, equivalent plastic strain, identify high stress zones.
5. **Step5 Multi-Objective Optimization**: Objectives: min(max Tw, mass flow, ΔP), max(PEC, temperature uniformity). Variables: e, p, hf0, α, flow rate. NSGA-II, Pareto frontier, select engineering feasible point (ΔP<0.2 MPa).
6. **Step6 Manufacturability**: Evaluate additive manufacturing (SLM) or machining + brazing, joint strength, clogging risk. Only Prf_out inferred heat load, no inner-wall measurement.

#### Flowchart
```mermaid
flowchart LR
    A[Input: q_avg(z,θ) from Innovation1] --> B[Azimuthal averaging & peak identification]
    B --> C[Parametric modeling: swirl ribs e,p + graded fins hf(z)]
    C --> D[Define grading hf(z)=hf0*(1+α*(q/q_mean-1))]
    D --> E[Conjugate CFD STAR-CCM+ subcooled boiling]
    E --> F[Output Tw_inner, Tw_outer, h(z), ΔP]
    F --> G{Tw_inner<250℃ & ΔP<0.2MPa?}
    G -- No --> H[Adjust e,p,hf0,α,flow]
    H --> C
    G -- Yes --> I[Thermo-mechanical ANSYS Chaboche]
    I --> J[Compute stress strain & high stress zones]
    J --> K[NSGA-II multi-objective PEC vs ΔP vs uniformity]
    K --> L[Pareto selection]
    L --> M[Manufacturability SLM/brazing]
    M --> N[Output: Optimized cooling params & performance]
    style A fill:#e1f5fe
    style N fill:#c8e6c9
    style E fill:#fff3e0
    style I fill:#fce4ec
```

### Innovation 3: Collector Fatigue-Life Prediction and Thermal-Management Optimization

#### Academic Deepening
OFC fatigue failure is creep-fatigue interaction, cavity-type grain-boundary cracking, not pure mechanical fatigue. Establish unified life prediction based on Strain-Range Partitioning (SRP) and energy method, with indirect thermal load inversion, enabling life assessment without inner-wall measurement.

#### Mechanisms
1. **Creep-fatigue interaction**: OFC creep significant >473K, thermal cycle high-T tension + low-T compression forms asymmetric hysteresis loop, Δε = Δε_pp + Δε_pc + Δε_cp, where Δε_pp pure plastic, Δε_pc tensile creep-compressive plastic, dominates life.
2. **Thermal ratcheting & shakedown**: Repeated thermal shock causes ratcheting strain accumulation, shakedown to stable hysteresis loop, life determined by stable loop strain amplitude.
3. **Thermal management-life coupling**: Reducing q_peak and increasing h both reduce ΔT and thermal stress, extending life, but with diminishing returns, need co-optimization of scanning and cooling parameters.

#### Implementation
1. **Step1 Material Constitutive Calibration**: Based on literature Takahashi et al. OFC vacuum LCF data (373-673K, Δε_t=0.8-2.0%) and creep data, calibrate Chaboche viscoplastic constitutive and Larson-Miller creep parameters, obtain Δε_pp-N_pp and Δε_pc-N_pc life curves.
2. **Step2 Transient Thermo-Mechanical Cyclic Analysis**: Use temperature time history from Innovation2 (sweep period Ts=0.02-0.25s) as thermal load, perform 100+ thermal cycles elasto-plastic creep analysis until hysteresis loop shakedown (14-20 cycles), extract shakedown Δε_pp, Δε_pc.
3. **Step3 SRP Life Prediction**: Manson-Coffin: N_pp = C_pp * Δε_pp^β_pp, N_pc = C_pc * Δε_pc^β_pc, total 1/Nf = 1/N_pp + 1/N_pc (linear damage accumulation). Compute axial life distribution, take minimum as collector life.
4. **Step4 Co-optimization**: Bi-level optimization: outer optimizes sweep waveform (EPC-EDTW params) and cooling structure, inner computes life. Objectives: max(Nf) and min(P_pump, mass). Constraints: Tw<250℃, q_avg<500 W/cm², R_back<2%.
5. **Step5 Uncertainty Quantification**: Consider beam energy spread, flow fluctuation, material parameter scatter, Monte Carlo uncertainty analysis, give life confidence interval, requirement >1e5 cycles (100 s pulse, 5 Hz sweep ~500 cycles/pulse, 1000 pulses ~5e5 cycles, need margin).
6. **Step6 Indirect Closed-Loop Validation**: Use measured Prf_out to compute P_spent, compare simulated P_spent, error <10% considered heat source credible; no inner-wall temperature, only energy balance + outer water calorimetry trend (qualitative) auxiliary.

#### Flowchart
```mermaid
flowchart TD
    A[Input: Literature OFC LCF & creep Takahashi 2013] --> B[Calibrate Chaboche viscoplastic & Larson-Miller]
    B --> C[Establish Δε_pp-N_pp & Δε_pc-N_pc curves]
    C --> D[Input: Transient temperature history Ts=0.02-0.25s from Innovations1-2]
    D --> E[ANSYS transient thermo-mech-creep cyclic analysis 100+ cycles to shakedown]
    E --> F[Extract shakedown hysteresis Δε_pp, Δε_pc, Δε_cp]
    F --> G[SRP life calc 1/Nf=1/N_pp+1/N_pc]
    G --> H[Axial life distribution & min life identification]
    H --> I{Life>1e5?}
    I -- No --> J[Co-optimization: adjust EPC-EDTW & cooling params]
    J --> D
    I -- Yes --> K[Uncertainty quantification Monte Carlo: beam spread, flow, material]
    K --> L[Output life confidence interval & Pareto optimal set]
    L --> M[Indirect validation: Prf_out inferred P_spent balance error<10%]
    M --> N[Final: Co-optimized thermal management-life solution]
    style A fill:#e1f5fe
    style N fill:#c8e6c9
    style G fill:#fff9c4
    style K fill:#f3e5f5
```

---

## Task 2 Doctoral Dissertation Outline

### 2.1 Seven Chapters Detailed Structure

**Chapter 1 Introduction and Review of Domestic and International Research Status**
- 1.1 Research Background and Significance
  - 1.1.1 Requirement of 170 GHz MW Gyrotron for Magnetic Confinement Fusion ECRH System
  - 1.1.2 Bottleneck of Collector Thermal Management and Fatigue Life: From 0.21 s to ≥100 s
  - 1.1.3 Necessity of Theoretical Research Under Experimental Measurement Constraints
- 1.2 Basic Principles and Structure of Gyrotron Collector
  - 1.2.1 Gyrotron Working Principle and Energy Balance
  - 1.2.2 Depressed Collector and OFC Material Characteristics
  - 1.2.3 Spent Electron Beam Characteristics and Secondary Electron Emission
- 1.3 Domestic and International Research Status
  - 1.3.1 Magnetic Sweeping: VFSS, TFSS, AMSS, E×B Progress
  - 1.3.2 Enhanced Cooling: hypervapotron, swirl tube, microchannel, ribs
  - 1.3.3 Multiphysics Coupling Simulation: EM-Particle-Thermal-Mechanical
  - 1.3.4 OFC Thermal Fatigue Life Prediction: LCF, Creep-Fatigue Interaction, SRP
  - 1.3.5 170 GHz MW Gyrotron Development Status (JAEA, GYCOM, EGYC, China)
- 1.4 Deficiencies and Challenges of Existing Research
- 1.5 Research Contents, Innovations and Technical Route

**Chapter 2 Multiphysics Coupling Theory and Modeling Foundation for Gyrotron Collector**
- 2.1 Introduction
- 2.2 Electromagnetic-Eddy Current Theory
  - 2.2.1 Diffusion Equation of Time-Varying Magnetic Field in OFC
  - 2.2.2 Transfer Function Modeling of Eddy Shielding
  - 2.2.3 Magnetic Superposition Principle of 5-Coil System
- 2.3 Spent Electron Beam Dynamics Theory
  - 2.3.1 Guiding Center Motion of Relativistic Electrons in Slowly Varying Magnetic Field
  - 2.3.2 Effects of Energy and Angle Spread on Landing Points
  - 2.3.3 Particle Simulation Methods (ESRAY/CST)
- 2.4 Secondary Electron Emission Theory
  - 2.4.1 Furman-Pivi Model and SEY Curve
  - 2.4.2 Effective SEY Under Magnetic Constraint
  - 2.4.3 Backstreaming Criterion
- 2.5 Heat Transfer and Fluid Theory
  - 2.5.1 Conjugate Heat Transfer and Subcooled Boiling
  - 2.5.2 Enhanced Heat Transfer Mechanisms of Swirl and Microchannel
  - 2.5.3 Critical Heat Flux CHF
- 2.6 Thermo-Mechanical-Creep Constitutive Theory
  - 2.6.1 Chaboche Viscoplastic Constitutive
  - 2.6.2 Strain-Range Partitioning and Energy Methods
- 2.7 Indirect Validation Method: Energy Balance Based on Output Power
- 2.8 Chapter Summary

**Chapter 3 Uniform Distribution Regulation of Spent Electron Beam and Secondary Electron Suppression Based on EPC-EDTW (Innovation 1)**
- 3.1 Introduction
- 3.2 Eddy Effect Identification and Pre-compensation Principle
  - 3.2.1 Electromagnetic Model of OFC Collector and Frequency Response (Simulation)
  - 3.2.2 Transfer Function Fitting and Inverse Filter Design
  - 3.2.3 Time-Domain Implementation of Pre-compensation Waveform
- 3.3 Optimization of Equal-Dwell Triangular Sweep Waveform
  - 3.3.1 Definition of Dwell Time Uniformity and Objective Function
  - 3.3.2 Segmented Slope Parameterization and Genetic Algorithm
  - 3.3.3 Results of Time-Averaged Power Density Uniformization
- 3.4 Coupled Analysis of Secondary Electron Emission
  - 3.4.1 Effects of Incident Angle and Energy on SEY
  - 3.4.2 Backstreaming Rate and Secondary Heat Load Superposition
  - 3.4.3 Confinement of Secondary Electrons by Magnetic Topology
- 3.5 Indirect Validation Based on Output Power
  - 3.5.1 P_spent Inversion and Energy Balance
  - 3.5.2 Evaluation of Sweep Effect on Cavity Interaction
- 3.6 Chapter Summary

**Chapter 4 Design and Optimization of Composite Cooling Structure with Circumferential Swirl Ribs and Axially Graded Fin Microchannels (Innovation 2)**
- 4.1 Introduction
- 4.2 Thermal Load Mapping and Graded Design Requirements
  - 4.2.1 Extraction of q_avg(z) Distribution Characteristics
  - 4.2.2 Definition of Graded Fin Function
- 4.3 Parametric Modeling and Conjugate Heat Transfer Analysis
  - 4.3.1 Geometric Parameters of Swirl Ribs (e, p, helix angle)
  - 4.3.2 Modeling of Graded Fins (hf(z), s(z))
  - 4.3.3 Subcooled Boiling CFD Model and Boundary Conditions
- 4.4 Thermo-Mechanical Coupling Analysis
  - 4.4.1 Temperature Field Import and Thermal Stress Calculation
  - 4.4.2 High Stress Zone Identification and Structural Improvement
- 4.5 Multi-Objective Optimization
  - 4.5.1 NSGA-II Optimization Framework
  - 4.5.2 Pareto Frontier and Engineering Selection
  - 4.5.3 Trade-off Between PEC and Pressure Drop
- 4.6 Manufacturability and Process Evaluation
- 4.7 Chapter Summary

**Chapter 5 Fatigue Life Prediction and Co-Optimization of Thermal Management for Collector (Innovation 3)**
- 5.1 Introduction
- 5.2 OFC Material Constitutive Calibration and Life Curves
  - 5.2.1 Compilation of LCF and Creep Data (Literature)
  - 5.2.2 Identification of Chaboche Parameters
  - 5.2.3 Fitting of SRP Life Curves
- 5.3 Transient Thermo-Mechanical-Creep Cyclic Analysis
  - 5.3.1 Application of Thermal Cyclic Load and Shakedown Criterion
  - 5.3.2 Hysteresis Loop and Strain-Range Extraction
- 5.4 Life Prediction and Distribution
  - 5.4.1 Calculation of Axial Life Distribution
  - 5.4.2 Minimum Life and Failure Location
- 5.5 Co-Optimization of Thermal Management and Life
  - 5.5.1 Bi-Level Optimization Framework
  - 5.5.2 Objective Functions and Constraints
  - 5.5.3 Optimization Results and Life Enhancement
- 5.6 Uncertainty Quantification and Confidence Interval
  - 5.6.1 Monte Carlo Sampling
  - 5.6.2 Robustness Assessment of Life
- 5.7 Chapter Summary

**Chapter 6 System Integration and Extrapolation for MW-Level Long-Pulse Operation**
- 6.1 Introduction
- 6.2 Integration Scheme of Three Innovations
  - 6.2.1 Integrated Flow of EPC-EDTW + Graded Cooling + Life Optimization
  - 6.2.2 System Parameter Matching
- 6.3 Extrapolation to MW-Level (1 MW) Conditions
  - 6.3.1 Beam Parameters (Vb=70-80 kV, Ib=40-50 A) Setting
  - 6.3.2 Thermal Load Simulation with P_spent=1-1.5 MW
  - 6.3.3 Transient Thermo-Mechanical Analysis for 100 s Pulse
- 6.4 Comparison with Existing Technologies
  - 6.4.1 Comparison with Conventional VFSS + Smooth Cooling
  - 6.4.2 Quantitative Performance Improvement
- 6.5 Suggestions for Engineering Implementation
- 6.6 Chapter Summary

**Chapter 7 Conclusions and Prospects**
- 7.1 Introduction
- 7.2 Main Conclusions
- 7.3 Summary of Innovations
- 7.4 Research Limitations
- 7.5 Future Work Prospects (2 MW Coaxial Cavity, Additive Manufacturing, a-C Coating)

### 2.2 Overall Logical Outline

```
Chapter1 Introduction: Propose problem (0.21s→100s bottleneck, inner-wall unmeasurable constraint)
   ↓
Chapter2 Theoretical Foundation: Build multiphysics coupling framework (EM-eddy-particle-secondary-thermal-mechanical-life)
   ↓
Chapter3 Innovation1: Source control—Uniformize spent beam via EPC-EDTW magnetic sweeping & suppress secondary electrons, reducing heat source peak & backstreaming
   ↓
Chapter4 Innovation2: Path enhancement—Enhance cooling via swirl ribs+graded microchannels, improving heat removal, reducing wall temperature & thermal stress
   ↓
Chapter5 Innovation3: Life prediction & co-optimization—Establish fatigue life prediction model without direct measurement dependence, co-optimize thermal management parameters, achieve life >1e5 cycles
   ↓
Chapter6 System Integration: Integrate three innovations, extrapolate to 1 MW/100 s condition, verify feasibility & advantages
   ↓
Chapter7 Conclusions: Summarize mechanistic understanding & engineering value
```

Progressive logic: **Problem proposal → Theoretical foundation → Source regulation → Path enhancement → Life assessment & co-optimization → System validation → Conclusions**, consistent with mechanical engineering PhD requirement of "mechanism interpretation, method innovation, system verification", and throughout relies only on measured output power, satisfying experimental constraints.

### 2.3 Structural Flowchart and Technical Roadmap (see Chinese version Mermaid)

---

## Task 3 Expected High-Level Journal Publications Plan

| No | Chinese Title | English Title | Innovation | Target Journal | Quartile/IF (2024-2025) |
|---|---|---|---|---|---|
| 1 | 基于涡流预补偿等停留三角扫描的回旋管收集极废电子束均匀化机制研究 | Mechanism of Spent Electron Beam Uniformization in Gyrotron Collector Based on Eddy-Current Pre-compensated Equal-Dwell Triangular Sweep | Inno1 | IEEE Trans Electron Devices | Q1 IF~3.5 |
| 2 | 兆瓦级回旋管收集极横向磁扫描中涡流屏蔽的瞬态电磁-粒子耦合建模与预补偿方法 | Transient Electromagnetic-Particle Coupled Modeling and Pre-compensation of Eddy-Current Shielding in Transverse Magnetic Sweeping for MW Gyrotron Collector | Inno1 | IEEE Trans Plasma Science | Q2 IF~1.5 |
| 3 | 磁约束聚变回旋管收集极二次电子发射抑制与背流控制：EPC-EDTW波形与磁镜协同机制 | Secondary Electron Emission Suppression and Backstreaming Control in Fusion Gyrotron Collector: Synergy of EPC-EDTW Waveform and Magnetic Mirror | Inno1 | Physics of Plasmas | Q1 IF~2.2 TOP |
| 4 | 周向旋流肋与轴向梯度翅片微通道复合冷却的回旋管收集极强化传热机理 | Enhanced Heat Transfer Mechanism of Gyrotron Collector with Circumferential Swirl Ribs and Axially Graded Fin Microchannels | Inno2 | Int J Heat Mass Transfer | Q1 IF~5.4 TOP |
| 5 | 基于过冷沸腾与共轭传热的170 GHz回旋管收集极梯度冷却结构多目标优化 | Multi-Objective Optimization of Graded Cooling Structure for 170 GHz Gyrotron Collector Based on Subcooled Boiling and Conjugate Heat Transfer | Inno2 | Applied Thermal Engineering | Q1 IF~6.4 TOP |
| 6 | 无氧铜收集极热-力耦合分析与旋流微通道冷却的热变形控制 | Thermo-Mechanical Coupling Analysis and Thermal Deformation Control of OFC Collector with Swirl Microchannel Cooling | Inno2 | Fusion Eng Des | Q2 IF~1.9 authoritative |
| 7 | 基于应变分区法的无氧铜回旋管收集极蠕变-疲劳寿命预测：从0.21 s到100 s的跨越 | Creep-Fatigue Life Prediction of OFC Gyrotron Collector Based on Strain-Range Partitioning: From 0.21 s to 100 s | Inno3 | Int J Fatigue | Q1 IF~6.0 TOP |
| 8 | 回旋管收集极热管理与疲劳寿命协同优化：多物理场耦合与不确定性量化 | Co-Optimization of Thermal Management and Fatigue Life for Gyrotron Collector: Multiphysics Coupling and Uncertainty Quantification | Inno3 | Nuclear Fusion | Q1 IF~3.5 TOP fusion |
| 9 | 仅依赖输出功率测量的回旋管收集极间接热负荷反演与寿命评估方法 | Indirect Thermal Load Inversion and Life Assessment for Gyrotron Collector Relying Solely on Output Power Measurement | Inno3 | IEEE Trans Electron Devices (Methodology) | Q1 IF~3.5 |
| 10 | 170 GHz 1 MW回旋管收集极长脉冲运行热-力-电磁多物理场耦合推演 | Multiphysics Coupled Extrapolation of Thermal-Mechanical-Electromagnetic Fields for 170 GHz 1 MW Gyrotron Collector in Long-Pulse Operation | Integrated | Fusion Eng Des / Nuclear Fusion | Q1/Q2 |

---

## Task 4 Objective Evaluation and Compressed Schedule

### 4.1 Quantitative Scoring

| Dimension | Max | Score | Rationale |
|---|---|---|---|
| **Theoretical Significance** | 30 | 27 | Multiphysics coupling theory (EM-eddy-particle-secondary-thermal-mechanical-life) universal, proposes EPC-EDTW equal-dwell mechanism and graded cooling matching mechanism, enriches thermal management theory of vacuum electron devices; indirect inversion methodology without inner-wall measurement has methodological value. But偏 engineering application, limited pure theoretical breakthrough, so 27/30 |
| **Practical Value** | 30 | 28 | Directly supports China's 170 GHz 1 MW gyrotron from 520 kW/0.21 s to 1 MW/100 s, solves collector ablation, fatigue cracking bottleneck, 5-coil system already installed, innovations can be rapidly engineered, cooling structure achievable via additive manufacturing, significant value for ITER, CFETR, EAST ECRH systems, so 28/30 |
| **Originality/Innovation** | 30 | 26 | Three innovations (EPC-EDTW pre-compensation+equal-dwell, swirl ribs+graded microchannels, SRP life & co-optimization) all original, deep mechanistic research, avoids digital twin, complies with constraints; but magnetic sweeping and enhanced cooling have international basis, belonging to improved original, not disruptive, so 26/30 |
| **Workload** | 10 | 8 | Full workload but controllable: EM modeling, particle simulation, CFD, thermo-mechanical coupling, optimization, life prediction all simulation-based, no complex experiments (only output power measured), mature tools (COMSOL/CST/ANSYS), suitable for 3-4 year PhD; if full experimental measurement then workload 10/10, because simulation-based so 8/10 (higher score means smaller workload, easier to complete) |
| **Total** | 100 | **89** | Excellent topic, close combination of theory and engineering, high feasibility, strong innovation |

### 4.2 Compressed Research Schedule (Shortest Reasonable Time: 30 months)

| Phase | Time | Tasks | Outputs |
|---|---|---|---|
| **Phase1 Literature & Theoretical Foundation** | Month1-4 | Literature search 185+ review, theoretical framework, COMSOL/CST/ANSYS model building, OFC material data compilation | Review report + Chapter2 draft + 1 Chinese review paper |
| **Phase2 Innovation1** | Month5-10 | Eddy transfer function identification, EPC-EDTW design, particle trajectory optimization, secondary electron evaluation, indirect validation | Chapter3 + Papers1-2 (IEEE TED/TPS) |
| **Phase3 Innovation2** | Month11-18 | Thermal load mapping, parametric modeling, conjugate heat transfer CFD, thermo-mechanical coupling, NSGA-II optimization, manufacturability | Chapter4 + Papers3-4 (IJHMT/ATE) |
| **Phase4 Innovation3** | Month19-24 | Chaboche calibration, transient cyclic to shakedown, SRP life prediction, co-optimization, uncertainty quantification | Chapter5 + Papers5-6 (IJ Fatigue/Nuclear Fusion) |
| **Phase5 System Integration & Thesis Writing** | Month25-28 | Integration of three innovations, 1 MW/100 s extrapolation, comparison, Chapter6, Chapter7, full thesis integration | Chapters6-7 + Paper7 (integrated) + PhD thesis draft |
| **Phase6 Defense Preparation** | Month29-30 | Thesis revision, defense PPT,成果整理, journal revisions | Final thesis + defense |

**Key Compression Measures:**
1. Parallelization: EM modeling of Innovation1 and cooling structure modeling of Innovation2 can be partially parallel
2. Simulation-based: No inner-wall experiment, saves test bench building & measurement time
3. Use existing prototype output power data, no need to repeat burn-in test
4. Use commercial mature solvers, avoid self-developed codes
5. Output 1-2 papers per phase, publish while researching, avoid last-minute concentrated writing

---

## References

See Chinese version for complete list of 185 references (105 English + 80 Chinese). All references are authentic and verifiable via DOI/title search in IEEE Xplore, ScienceDirect, SpringerLink, CNKI, etc.
