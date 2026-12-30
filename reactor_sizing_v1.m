%[text] ## Chemical Reactor Sizing and Sensitivity Analysis
%[text] Author: Joshua Smith
%[text] January 2027
%[text] Version 1.0
%[text] 
%[text] Calculates and compares CSTR and PFR volumes
%[text] under first-order reaction kinetics.
%[text] 
%[text] See README.md for governing equations, model
%[text] assumptions, verification, and limitations.
%[text] Model Assumptions
%[text] - Steady-state operation
%[text] - Isothermal operation
%[text] - Irreversible, first-order reaction kinetics
%[text] - Constant volumetric flow rate
%[text] - Constant reaction rate constant
%[text] - Negligible mass transfer limitations
%[text] - Perfect mixing in CSTRs
%[text] - Ideal plug flow in PFRs \
%[text] `This model is intended for educational purposes and idealized reactor analysis only.`
% define the variables %

disp("First, enter base values that will be used to calculate the volume of the reactor.") %[output:6799d3d0]
% volumetric flowrate %
prompt_1 = "Enter the volumetric flowrate of the reactor in desired units (volume/time): ";
V_dot_base_str = input(prompt_1, "s");
V_dot_base = str2double(V_dot_base_str);
if isnan(V_dot_base) || V_dot_base <= 0 || isinf(V_dot_base) || ~isreal(V_dot_base)
    disp("Volumetric flow rate must be a positive, finite number.")
    return
end
% inlet concentration of A %
prompt_2 = "Enter the concentration of A (mol/volume) into the reactor in desired units (must match volume units):";
C_A_b_in_str = input(prompt_2,"s");
cA0 = str2double(C_A_b_in_str);
if ~isreal(cA0) || isnan(cA0) || cA0 <= 0 || isinf(cA0)
    disp("Concentration of A must be a positive, finite number.")
    return
end
% rate constant %
prompt_3 = "Enter the rate constant (1/time) in desired units (must match time units with volumetric flow rate):";
k_b_str = input(prompt_3,"s");
k_base = str2double(k_b_str);
if  ~isreal(k_base) || isnan(k_base) || k_base <= 0 || isinf(k_base)
    disp("Rate constant must be a positive, finite number.")
    return
end
% conversion amount %
prompt_4 = "Enter the conversion percentage (%):";
x_A_b_str = input(prompt_4,"s");
x_A_base = str2double(x_A_b_str);
if ~isreal(x_A_base) || isnan(x_A_base) || x_A_base <= 0 || isinf(x_A_base) || x_A_base >= 100
    disp("Conversion percentage must be a positive, finite number between 0 and 100.")
    return
end
x_A_b_fraction = x_A_base / 100;
prompt_0 = "Do you want to see individual calculations (Y) or sensitivity analysis (N)? (Y/N)?";
user_response = input(prompt_0,"s");
if user_response == "Y" || user_response == "y" %[output:group:7373d2c8]

    % Calculation for continuous stirred tank reactors %
    % inlet molar flow rate conversion %
    n_dot_in = cA0 * V_dot_base;
    % rate of consumption formula %
    r_cons_A = x_A_b_fraction * n_dot_in;
    % outlet concentration calculation %
    cA_out = (n_dot_in - r_cons_A) / V_dot_base; %[output:877932a8]
    r_rxn_A = k_base * cA_out;
    V_CSTR = (x_A_b_fraction .* V_dot_base) ./ (k_base .* (1 - x_A_b_fraction));
    tau_CSTR = V_CSTR / V_dot_base;
    % Calculation for plug flow reactors %
    V_PFR = (-1 * V_dot_base * log1p(-x_A_b_fraction)) / k_base;
    tau_PFR = V_PFR / V_dot_base;
     fprintf("\nREACTOR SIZING RESULTS\n"); %[output:78dd8f61]
     fprintf("-------------------------------\n"); %[output:99c16b92]

     fprintf("Volumetric flow rate: %.4g volume/time\n", V_dot_base);
     fprintf("Rate constant: %.4g 1/time\n", k_base);
     fprintf("Inlet concentration: %.4g mol/volume\n", cA0); %[output:6536da7a]
     fprintf("Outlet concentration: %.4g mol/volume\n", cA_out); %[output:79a62cf7]
     fprintf("Inlet molar flow rate: %.4g mol/time\n", n_dot_in); %[output:6eced45e]
     fprintf("Reactant consumption rate: %.4g mol/time\n", r_cons_A); %[output:38ee1527]
     fprintf("CSTR reaction rate: %.4g mol/(volume*time)\n", r_rxn_A); %[output:652fc7fa]
     fprintf("Conversion: %.4g%%\n", x_A_base); %[output:9081248c]

     fprintf("\nREACTOR COMPARISON\n"); %[output:2e09a26a]
     fprintf("-------------------------------\n"); %[output:27d41ff2]

     fprintf("CSTR volume: %.4g volume units\n", V_CSTR); %[output:59ae4d9d]
     fprintf("PFR volume: %.4g volume units\n", V_PFR); %[output:3d0961f2]
     fprintf("CSTR residence time: %.4g time units\n", tau_CSTR); %[output:043da618]
     fprintf("PFR residence time: %.4g time units\n", tau_PFR); %[output:1c43f4ec]
    return
elseif user_response == "N" || user_response == "n"
    % start of graphs %
    x_A_range = 0:0.5:95;
    x_A_range_fraction = x_A_range ./ 100;
    V_PFR_X = (-1 .* V_dot_base .* log1p(-x_A_range_fraction)) ./ k_base;
    V_CSTR_X = (x_A_range_fraction .* V_dot_base) ./ (k_base .* (1 - x_A_range_fraction));
    figure
    plot(x_A_range,V_CSTR_X,"b",LineWidth=1.5)
    xlabel("Percent Converted of A (%)")
    ylabel("Volume of Reactor")
    title("Volume of CSTRs vs. PFRs" + newline + "in First Order Reactions Based on Conversion")
    subtitle("Volumetric Flow Rate = " + V_dot_base + " volume/time, k = " + k_base + " 1/time")
    hold on
    plot(x_A_range,V_PFR_X,"r",LineWidth=1.5)
    legend("CSTR","PFR","Location","northwest")
    grid on
    hold off %[output:group:7373d2c8]
%%
    V_dot_range = linspace(0.1*V_dot_base,2*V_dot_base,100);
    V_CSTR_V = (x_A_b_fraction .* V_dot_range) ./ (k_base .* (1 - x_A_b_fraction));
    V_PFR_V = (-1 .* V_dot_range .* log1p(-x_A_b_fraction)) ./ k_base;
    figure
    plot(V_dot_range,V_CSTR_V,"b",LineWidth=1.5)
    xlabel("Volumetric Flowrate (volume/time)")
    ylabel("Volume of Reactor")
    title("Volume of CSTRs vs. PFRs" + newline + "in First Order Reactions Based on Volumetric Flow Rate")
    subtitle("Conversion = " + x_A_base + "%, k = " + k_base + " 1/time")
    hold on
    plot(V_dot_range,V_PFR_V,"r",LineWidth=1.5)
    legend("CSTR","PFR","Location","northwest")
    grid on
    hold off

%%
    k_range = linspace(0.1*k_base,2*k_base,100);
    V_CSTR_k = (x_A_b_fraction .* V_dot_base) ./ (k_range .* (1 - x_A_b_fraction));
    V_PFR_k = (-1 .* V_dot_base .* log1p(-x_A_b_fraction)) ./ k_range;
    figure
    plot(k_range,V_CSTR_k,"b",LineWidth=1.5)
    xlabel("Rate Constant (1/time)")
    ylabel("Volume of Reactor")
    title("Volume of CSTRs vs. PFRs" + newline + "in First Order Reactions Based on Rate Constant")
    subtitle("Conversion = " + x_A_base + "%, Q = " + V_dot_base + " volume/time")
    hold on
    plot(k_range,V_PFR_k,"r",LineWidth=1.5)
    legend("CSTR","PFR","Location","northwest")
    grid on
    hold off

else
    disp("Please enter 'Y' or 'N'")
end


%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":52}
%---
%[output:6799d3d0]
%   data: {"dataType":"text","outputData":{"text":"First, enter base values that will be used to calculate the volume of the reactor.\n","truncated":false}}
%---
%[output:877932a8]
%   data: {"dataType":"textualVariable","outputData":{"name":"cA0","value":"2"}}
%---
%[output:78dd8f61]
%   data: {"dataType":"text","outputData":{"text":"\nREACTOR SIZING RESULTS\n","truncated":false}}
%---
%[output:99c16b92]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------\n","truncated":false}}
%---
%[output:6536da7a]
%   data: {"dataType":"text","outputData":{"text":"Inlet concentration: 2 mol\/volume\n","truncated":false}}
%---
%[output:79a62cf7]
%   data: {"dataType":"text","outputData":{"text":"Outlet concentration: 0.48 mol\/volume\n","truncated":false}}
%---
%[output:6eced45e]
%   data: {"dataType":"text","outputData":{"text":"Inlet molar flow rate: 68 mol\/time\n","truncated":false}}
%---
%[output:38ee1527]
%   data: {"dataType":"text","outputData":{"text":"Reactant consumption rate: 51.68 mol\/time\n","truncated":false}}
%---
%[output:652fc7fa]
%   data: {"dataType":"text","outputData":{"text":"CSTR reaction rate: 0.192 mol\/(volume*time)\n","truncated":false}}
%---
%[output:9081248c]
%   data: {"dataType":"text","outputData":{"text":"Conversion: 76%\n","truncated":false}}
%---
%[output:2e09a26a]
%   data: {"dataType":"text","outputData":{"text":"\nREACTOR COMPARISON\n","truncated":false}}
%---
%[output:27d41ff2]
%   data: {"dataType":"text","outputData":{"text":"-------------------------------\n","truncated":false}}
%---
%[output:59ae4d9d]
%   data: {"dataType":"text","outputData":{"text":"CSTR volume: 269.2 volume units\n","truncated":false}}
%---
%[output:3d0961f2]
%   data: {"dataType":"text","outputData":{"text":"PFR volume: 121.3 volume units\n","truncated":false}}
%---
%[output:043da618]
%   data: {"dataType":"text","outputData":{"text":"CSTR residence time: 7.917 time units\n","truncated":false}}
%---
%[output:1c43f4ec]
%   data: {"dataType":"text","outputData":{"text":"PFR residence time: 3.568 time units\n","truncated":false}}
%---
