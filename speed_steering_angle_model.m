s = load('imudata.mat');
data2 = s.Acceleration;
data = timetable2table(data2);

% Create a time vector
t = data{:, 1};

Acceleration_X = data{:, 2};
Acceleration_Y = data{:,3};

velocity_X = zeros(size(t));

velocity_X(1) = 0; % Initialize the first value

% Integrate acceleration to obtain velocity
for i = 2:length(t)
    dt = seconds(t(i) - t(i-1));        %converts durations to seconds
    velocity_X(i) = velocity_X(i-1) + data{i,2} * dt;
    curvature(i) = (velocity_X(i) .^ 2)/data{i,3};

    % Derive the steering angle
    steering_angle(i) = atan(1.561 * curvature(i));    %wheelbase=1.561m
end

% Plot the steering angle
figure;
plot(t, steering_angle);
xlabel('Time(t)');
ylabel('Steering Angle (radians)');
title('Steering Angle vs. Time');
grid on;