% Airbus A320 course model: steady, level-flight speed–altitude bounds.
s = 122.4;                % Reference area [m^2]
cd0 = 0.024;
weight = 42100 * 9.81;    % Weight [N]
inducedDragFactor = 0.0374;
seaLevelThrust = 240000;  % Rated thrust [N]
seaLevelDensity = 1.2256; % Air density [kg/m^3]
clMax = 2.56;
cruiseAltitudeKm = 11.28;
gamma = 1.4;
gasConstant = 286.9;     % [J/(kg K)]
maxMach = 0.8;

lowerAltitude = (0:11)';
upperAltitude = (12:20)';
altitudeKm = [lowerAltitude; upperAltitude];
lowerTemperature = 288.15 - 6.5 * lowerAltitude;
upperTemperature = repmat(lowerTemperature(end), size(upperAltitude));
temperature = [lowerTemperature; upperTemperature];
lowerDensity = seaLevelDensity * (lowerTemperature / 288.15).^4.256;
upperDensity = lowerDensity(end) * exp( ...
    -9.8 * (upperAltitude * 1000 - 11000) / (gasConstant * lowerTemperature(end)));
density = [lowerDensity; upperDensity];

thrust = seaLevelThrust * [(lowerDensity / seaLevelDensity).^0.7; ...
    1.43 * upperDensity / seaLevelDensity];
a = 0.5 * density * s * cd0;
b = 2 * inducedDragFactor * weight^2 ./ (density * s);
discriminant = thrust.^2 - 4 * a .* b;
realRoots = discriminant >= 0;
minThrustSpeed = nan(size(altitudeKm));
maxThrustSpeed = nan(size(altitudeKm));
root = sqrt(discriminant(realRoots));
minThrustSpeed(realRoots) = sqrt((thrust(realRoots) - root) ./ (2 * a(realRoots)));
maxThrustSpeed(realRoots) = sqrt((thrust(realRoots) + root) ./ (2 * a(realRoots)));

stallSpeed = sqrt(2 * weight ./ (density * s * clMax));
machLimitSpeed = maxMach * sqrt(gamma * gasConstant * temperature);
minSpeed = max(minThrustSpeed, stallSpeed);
maxSpeed = min(maxThrustSpeed, machLimitSpeed);
feasible = realRoots & minSpeed <= maxSpeed;
minSpeed(~feasible) = nan;
maxSpeed(~feasible) = nan;

figure;
hold on;
plot(stallSpeed, altitudeKm, '--', 'DisplayName', 'Stall bound');
plot(machLimitSpeed, altitudeKm, '--', 'DisplayName', 'Mach bound');
plot(minSpeed, altitudeKm, 'b-', 'LineWidth', 2, 'DisplayName', 'Feasible lower bound');
plot(maxSpeed, altitudeKm, 'k-', 'LineWidth', 2, 'DisplayName', 'Feasible upper bound');
yline(cruiseAltitudeKm, ':', 'DisplayName', 'Course cruise altitude');
title('Airbus A320 course model | flight envelope');
xlabel('True airspeed (m/s)');
ylabel('Altitude (km)');
legend('Location', 'best');
grid on;
