% Analytical range and endurance for the Airbus A320 course model.
s = 122.4;                % Reference area [m^2]
cd0 = 0.024;
weight = 42100 * 9.81;    % Initial weight [N]
inducedDragFactor = 0.0374;
cruiseDensity = 0.4129;   % Assumed fixed density [kg/m^3]
tsfc = 16.3 * 9.81e-6;   % Weight-based thrust-specific fuel consumption [1/s]
fuelFraction = 0:0.01:0.5;
logWeightRatio = -log(1 - fuelFraction);

clBestRange = sqrt(cd0 / (3 * inducedDragFactor));
cdBestRange = cd0 + inducedDragFactor * clBestRange^2;
bestRangeSpeed = sqrt(2 * weight / (cruiseDensity * s * clBestRange));
rangeMetres = bestRangeSpeed / tsfc * (clBestRange / cdBestRange) * logWeightRatio;

clBestEndurance = sqrt(cd0 / inducedDragFactor);
cdBestEndurance = cd0 + inducedDragFactor * clBestEndurance^2;
enduranceSeconds = (clBestEndurance / cdBestEndurance) / tsfc * logWeightRatio;

figure;
subplot(1, 2, 1);
plot(fuelFraction, rangeMetres / 1000, 'LineWidth', 2);
xlabel('Fuel-weight fraction');
ylabel('Range (km)');
grid on;
subplot(1, 2, 2);
plot(fuelFraction, enduranceSeconds / 3600, 'LineWidth', 2);
xlabel('Fuel-weight fraction');
ylabel('Endurance (h)');
grid on;
