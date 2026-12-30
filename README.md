
[![Open in MATLAB Online](https://www.mathworks.com/images/responsive/global/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=joshuaa-smith/chemical-reactor-sizing)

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

The reactor sizing calculator was created in MATLAB using reactor design equations, conditional logic, and vectorized equations.

### Input Collection and Validation

The program asks for four user-defined parameters, which are volumetric flow rate, inlet reactant concentration, first-order reaction rate constant, and desired percentage conversion. Inputs are then validated to make sure they are real, finite, and physically meaningful. Conversion percentages are converted into fractional values before calculating required reactor volume. All parameters can be entered in any consistent formatted units.

### Individual Reactor Calculations

The program utilizes engineering equations to calculate the required volumes and residence times of ideal CSTRs and PFRs. Additionally the calculator also calculates inlet molar flow rate, outlet reactant concentration, total reactant consumption rate, and the CSTR volumetric reaction rate. The results are displayed using formatted numerical outputs.

### Sensitivity Analysis

A one-at-a-time sensitivity analysis is performed to investigate the effects of these three independent variables:
+ Fractional conversion
+ Volumetric flow rate
+ Reaction rate constant
Conversion is varied from 0% to 95% in increments of 0.5 percentage points. Volumetric flow rate and reaction rate constant are independently varied from 10% to 200% of their respective baseline values using 100 evenly spaced data points.
During each analysis, the remaining operating parameters are held constant.

### Vectorized Calculations

MATLAB vectors and element-wise mathematical operations are used to calculate required reactor volumes across the ranges of the parameters. The log1p() function is used in PFR calculations to improve numerical accuracy at low fractional conversions.

### Data Visualization

Comparative plots are generated to visualize the relationship between each independent parameter and the required reactor volume. Consistent colors, legends, axis labels, and subtitles are used to distinguish reactor types and identify constant operating conditions. 

## Instructions for Use

### Software Requirements

- MATLAB or MATLAB Online
- No additional MATLAB toolboxes are required.
- A MathWorks account and appropriate MATLAB access may be required for MATLAB Online.

### Option 1: Run Using MATLAB Online

1. Click the **Open in MATLAB Online** badge below.
2. Sign in to your MathWorks account if prompted.
3. Open `reactor_sizing.m`.
4. Select **Run** to execute the program.
5. Enter the requested operating parameters.
6. Select individual reactor calculations (Y) or sensitivity analysis (N).

[![Open in MATLAB Online](https://www.mathworks.com/images/responsive/global/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=USERNAME/chemical-reactor-sizing)

### Option 2: Run Using MATLAB Desktop

1. Download `reactor_sizing.m` from this repository.
2. Open the file in MATLAB.
3. Select **Run** in the MATLAB Editor.
4. Enter the requested operating parameters.
5. Select the desired operating mode.

### Required Inputs

| Parameter | Units | Valid Range |
| --- | --- | --- |
| Volumetric flow rate | Volume/time | Greater than 0 |
| Inlet reactant concentration | mol/volume | Greater than 0 |
| Reaction rate constant | 1/time | Greater than 0 |
| Desired conversion | % | Greater than 0 and less than 100 |

All numerical inputs must be real and finite. Consistent volume and time units must be maintained throughout the calculations.

### Operating Modes

#### Individual Reactor Calculations (Y)

Calculates and displays:

- Inlet and outlet reactant concentrations
- Inlet molar flow rate
- Total reactant consumption rate
- CSTR volumetric reaction rate
- Required CSTR and PFR volumes
- CSTR and PFR residence times

#### Sensitivity Analysis (N)

Generates three comparative plots:

- Reactor volume vs. conversion
- Reactor volume vs. volumetric flow rate
- Reactor volume vs. reaction rate constant

Each sensitivity analysis varies one independent parameter while holding the remaining operating parameters constant.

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
