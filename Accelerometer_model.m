s =load('imu.mat');
data = s.Acceleration;
data2 = timetable2table(data);
acceleration_X = (data2{:,2});
% Create a time vector
t = 0:0.019:41.857;
% Plot the simulated data
figure(1);
plot(t, acceleration_X);
title('True Acceleration X-axis');
xlabel('Time (s)');
ylabel('Acceleration X-axis (m/s^2)');

% Define an array of noise amplitudes corresponding to each time point
acceleration_X_noise_removed = acceleration_X;
for i=1:length(acceleration_X_noise_removed)
    if acceleration_X_noise_removed(i)>4 || acceleration_X_noise_removed(i)<-4
        acceleration_X_noise_removed(i) = mean(acceleration_X);
    end
end

hold on
plot(t, acceleration_X_noise_removed);
title('removed noise Accelerometer Output X-axis');
xlabel('Time (s)');
ylabel('Acceleration X-axis (m/s^2)');

legend('True Acceleration','No noise Acceleration Output');


%Y-axis
figure(2);
acceleration_Y = (data2{:,3});
plot(t, acceleration_Y);
title('True Acceleration Y-axis');
xlabel('Time (s)');
ylabel('Acceleration Y-axis(m/s^2)');

acceleration_Y_noise_removed = acceleration_Y;
for i=1:length(acceleration_Y_noise_removed)
    if acceleration_Y_noise_removed(i)>6 || acceleration_Y_noise_removed(i)<-6
        acceleration_Y_noise_removed(i) = mean(acceleration_Y);
    end
end
hold on
plot(t, acceleration_Y_noise_removed);
title('noise removed Accelerometer Output Y-axis');
xlabel('Time (s)');
ylabel('Acceleration Y-axis(m/s^2)');

legend('True Acceleration','No Noise Acceleration Output');

%Z-axis
figure(3);
acceleration_Z = (data2{:,4}) - 9.81;
plot(t, acceleration_Z);
title('True Acceleration Z-axis');
xlabel('Time (s)');
ylabel('Acceleration Z-axis(m/s^2)');

acceleration_Z_noise_removed = acceleration_Z;
for i=1:length(acceleration_Z_noise_removed)
    if acceleration_Z_noise_removed(i)>4 || acceleration_Z_noise_removed(i)<-4
        acceleration_Z_noise_removed(i) = mean(acceleration_Z);
    end
end
hold on
plot(t, acceleration_Z_noise_removed);
title('noise removed Accelerometer Output Z-axis');
xlabel('Time (s)');
ylabel('Acceleration Z-axis(m/s^2)');
 
legend('True Acceleration','No noise Acceleration Output');