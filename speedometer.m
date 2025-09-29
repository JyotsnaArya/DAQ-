s = load("imudata.mat");
data2 = s.Acceleration;
data = timetable2table(data2);

% Create a time vector
t = second(data{:, 1})+minute(data{:,1})*60+hour(data{:,1})*3600;
t = t - t(1);

Acceleration_X = data{:, 2};
Acceleration_Y = data{:,3};
Acceleration_Z = data{:,4}-9.81;

velocity_X = zeros(size(t));
velocity_Y = zeros(size(t));
velocity_Z = zeros(size(t));

velocity_X(1) = 0; % Initialize the first value
velocity_Y(1) = 0;
velocity_Z(1) = 0;
velocity_X = cumtrapz(t,Acceleration_X);
velocity_Y = cumtrapz(t,Acceleration_Y);
velocity_Z = cumtrapz(t,Acceleration_Z);
% Plot speed of the car
figure(1);
plot(t, velocity_X);
xlabel('Time (s)');
ylabel('Speed (m/s)');
title('Car Speed X-axis vs. Time');
grid on;

figure(2);
plot(t, velocity_Y);
xlabel('Time (s)');
ylabel('Speed (m/s)');
title('Car Speed Y-axis vs. Time');
grid on;

% Plot speed of the car
figure(3);
plot(t, velocity_Z);
xlabel('Time (s)');
ylabel('Speed (m/s)');
title('Car Speed Z-axis vs. Time');
grid on;
