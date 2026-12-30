# Chemical Reactor Sizing and Sensitivity Analysis

**Author:** Joshua Smith  
**Software:** MATLAB  
**Version:** 1.0

## Project Overview

A MATLAB calculator designed to calculate continuous stirred tank reactor (CSTR) and plug flow reactor (PFR) volumes based on assumptions listed below. 
This was designed so that I could achieve a greater knowledge of both MATLAB and reactor sizing equations. 

## Objectives

+ Develop a MATLAB-based computational tool to calculate:
  + CSTR volume requirements accurately
  + PFR volume requirements accurately
+ Compare CSTR and PFR volume requirements.
+ Compare CSTR and PFR residence times.
+ Visually represent CSTR and PFR volumes vs. dependent variables.
+ Apply steady-state material balances to reactor sizing.
+ Apply first-order reaction kinetics to reactor sizing.
+ Investigate the effects of the following on required reactor volume through sensitivity analysis:
  + Conversion
  + Volumetric flow rate
  + Reaction rate constant
+ Identify and communicate the engineering assumptions and limitations of the model.

## Model Assumptions

+ Steady-state reaction
+ Constant rate constant
+ Constant volumetric flow rate
+ Isothermal conditions
+ Ideal reactor behavior
+ First-order, irreversible reaction kinetics

## Governing Equations

### Continuous Stirred-Tank Reactor (CSTR)

$$
V_{\mathrm{CSTR}} = \frac{\dot{V}X_A}{k(1-X_A)}
$$

### Plug-Flow Reactor (PFR)

$$
V_{\mathrm{PFR}} = -\frac{\dot{V}}{k}\ln(1-X_A)
$$

## Computational Methodology

## Instructions for Use

## Results and Sensitivity Analysis

### Effect of Conversion

![Conversion Sensitivity](figures/volume_vs_conversion.png)

### Effect of Volumetric Flow Rate

![Flow Rate Sensitivity](figures/volume_vs_flow_rate.png)

### Effect of Reaction Rate Constant

![Rate Constant Sensitivity](figures/volume_vs_rate_constant.png)

## Engineering Findings

## Model Verification

## Model Limitations

## Future Improvements

## References
