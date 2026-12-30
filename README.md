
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

The program asks for four user-defined parameters, which are volumetric flow rate, inlet reactant concentration, first-order reaction rate constant, and desired percentage conversion. Inputs are then validated to make sure they are real, finite, and physically meaningful. Conversion percentages are converted into fractional values before calculating required reactor volume. All parameters can be entered in any consistently formatted units.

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

[![Open in MATLAB Online](https://www.mathworks.com/images/responsive/global/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=joshuaa-smith/chemical-reactor-sizing)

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

### Error Handling

If an invalid input is entered, the program displays an error message and terminates. Rerun the program to enter corrected operating parameters.

### Disclaimer

This model is intended for educational purposes and idealized reactor analysis only. It is not intended for industrial reactor design.

## Results and Sensitivity Analysis

### Effect of Conversion

![Conversion Sensitivity](figures/volume_vs_conversion.png)

### Effect of Volumetric Flow Rate

![Flow Rate Sensitivity](figures/volume_vs_flow_rate.png)

### Effect of Reaction Rate Constant

![Rate Constant Sensitivity](figures/volume_vs_rate_constant.png)

## Engineering Findings

### Effect of Conversion

The required volume of both CSTRs and PFRs increases nonlinearly as conversion increases. However, required CSTR volume increases more rapidly than PFR volumea t higher conversions.

This occurs because the reactant concentration throughout an ideal CSTR is the same as its outlet concentration, resulting in a lower reaction rate. Conversely, a PFR maintains higher reactant concentrations and reaction rates near its inlet.
As conversion approaches 100%, the theoretical volume requirements of both reactors approach infinity.

### Effect of Volumetric Flow Rate

The required reactor volume is directly proportional to the volumetric flow rate when conversion and the reaction rate constant are held constant. In other words, volumetric flow rate and required reactor volume have a linear relationship.

Increasing the volumetric flow rate increases the amount of reactant entering the reactor per unit time. Consequently, a larger reactor is required to maintain the desired conversion.

### Effect of Reaction Rate Constant

The required reactor volume is inversely proportional to the reaction rate constant when conversion and volumetric flow rate are held constant.

A larger reaction rate constant results in faster reactant consumption, reducing the reactor volume and residence time required to achieve the desired conversion.

### Effect of Inlet Concentration

Under first-order reaction kinetics and constant volumetric flow conditions, inlet reactant concentration does not affect the required reactor volume at a fixed fractional conversion.

Increasing the inlet concentration increases both the molar flow rate of the reactant and its reaction rate proportionally. These effects cancel in the analytical reactor sizing equations.

This relationship does not necessarily apply to other reaction orders or operating conditions.

### Comparison of Reactor Designs

Under the stated model assumptions, a PFR requires less volume and a shorter residence time than a CSTR to achieve the same positive fractional conversion.

However, a smaller reactor volume does not necessarily indicate a superior reactor design. Economic costs, heat transfer, pressure drop, maintenance, process control, and operational safety must also be considered when selecting a reactor type.

## Model Verification

| Test | Expected Result | Actual Result |
| --- | --- | --- |
| Negative flow rate | Rejected | Pass |
| Zero flow rate | Rejected | Pass |
| Negative inlet concentration | Rejected | Pass |
| Zero inlet concentration | Rejected | Pass |
| Negative rate constant | Rejected | Pass |
| Zero rate constant | Rejected | Pass |
| Negative conversion | Rejected | Pass |
| 0% conversion in individual mode | Rejected | Pass |
| 100% conversion | Rejected | Pass |
| Conversion above 100% | Rejected | Pass |
| Nonnumeric input | Rejected | Pass |
| Complex number | Rejected | Pass |
| Infinite value (Inf) | Rejected | Pass |
| Invalid operating mode | Error message | Pass |

Verification establishes that the computational implementation agrees with the analytical reactor sizing equations. Experimental validation of the model against physical reactor data is outside the scope of this project.

## Model Limitations

The computational model provides theoretical reactor sizing estimates under idealized operating conditions. The following limitations should be considered when interpreting the results:

+ Reaction kinetics: The model is limited to irreversible, first-order reactions and does not account for other reaction orders, reversible reactions, or competing reactions.
+ Temperature effects: Isothermal operation is assumed. The model does not incorporate energy balances, temperature-dependent reaction kinetics, or heat transfer requirements.
+ Nonideal reactor behavior: Perfect mixing and ideal plug flow are assumed. Dead zones, channeling, axial dispersion, and other nonideal flow characteristics are not considered.
+ Volumetric flow rate: The model assumes constant volumetric flow and does not account for significant fluid expansion or compression.
+ Mass transfer: Diffusion and mass transfer limitations are not incorporated into the reaction rate calculations.
+ Pressure effects: Pressure drop and the influence of pressure on reaction kinetics and fluid properties are not modeled.
+ Mechanical design: The calculator determines theoretical reactor volumes but does not specify reactor geometry, construction materials, or mechanical design requirements.
+ Economic considerations: Capital costs, operating costs, maintenance requirements, and economic feasibility are not evaluated.
+ Sensitivity analysis: Operating parameters are varied independently, so interactions between multiple changing parameters are not investigated.
+ Experimental validation: The model is verified against analytical equations rather than experimental reactor performance data.

Consequently, the calculated reactor volumes represent theoretical requirements under the specified assumptions. The model is intended for educational purposes and idealized reactor analysis only and should not be used as a standalone industrial reactor design tool.

## Future Improvements

+ Second order or more kintetics
+ Implement Arrhenius equation
+ Multivariable sensitivity analysis
+ Incorporate energy balances
+ Implement reactor cost estimation and optimization

## References

## References

### Chemical Reaction Engineering

1. University of Michigan. *Reactor Design: Mole Balances, Rate Laws, Stoichiometry, and Combined Design Equation.*
   [Lecture Materials](https://public.websites.umich.edu/~elements/5e/powerpoints/2013lectures/Lec7_PDF.pdf)

2. Cornell University. *Reactors.* Chemical Process Design.
   [Online Resource](https://design.cbe.cornell.edu/index.php?title=Reactors)

3. LearnChemE. *Minimized Volume for Reactors in Series.* University of Colorado Boulder.
   [Online Resource](https://learncheme.com/simulations/kinetics-reactor-design/minimized-volume-for-reactors-in-series/)

4. Brigham Young University. CBE 170 course materials and lecture notes. Fall 2026.

### Computational Methods and MATLAB

5. MathWorks. *Array vs. Matrix Operations.*
   [MATLAB Documentation](https://www.mathworks.com/help/matlab/matlab_prog/array-vs-matrix-operations.html)

6. MathWorks. *log1p — Compute Natural Logarithm of 1+X Accurately for Small X.*
   [MATLAB Documentation](https://www.mathworks.com/help/matlab/ref/double.log1p.html)

7. MathWorks. *MATLAB Documentation.*
   [Online Documentation](https://www.mathworks.com/help/matlab/)

