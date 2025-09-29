% Define analog input pin
ANALOG_IN_PIN = 'A0';

% Floats for resistor values in divider (in ohms)
R1 = 30000.0;
R2 = 7500.0;

% Float for Reference Voltage
ref_voltage = 5.0;

% Create Arduino object
a = arduino();

% Main loop
while true
    % Read the Analog Input
    adc_value = readVoltage(a, ANALOG_IN_PIN);
    
    % Determine voltage at ADC input
    adc_voltage = (adc_value * ref_voltage) / 1024.0;
    
    % Calculate voltage at divider input
    in_voltage = adc_voltage * (R1 + R2) / R2;
    
    % Print results to Command Window to 2 decimal places
    fprintf('Input Voltage = %.2f\n', in_voltage);
    
    % Short delay
    pause(0.5);
end
