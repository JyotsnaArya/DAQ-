% MATLAB script for Arduino GPS interface

% Define Arduino object
arduinoObj = serial('COM8', 'BaudRate', 9600); 
fopen(arduinoObj);

% Initialize variables
latitude = 0;
longitude = 0;

try
    % Main loop
    while true
        % Read NMEA sentence from Arduino
        nmeaSentence = fgetl(arduinoObj);
        
        % Display the received NMEA sentence
        disp(['Received NMEA: ' nmeaSentence]);
        
        % Parse NMEA sentence to extract GPS data
        if startsWith(nmeaSentence, '$GPGGA')
            gpsData = split(nmeaSentence, ',');
            latitude = str2double(gpsData(3));
            longitude = str2double(gpsData(5));
            
            % Display GPS data
            disp(['Latitude: ' num2str(latitude)]);
            disp(['Longitude: ' num2str(longitude)]);
        end
    end

catch ME
    % Handle errors
    disp(['Error: ' ME.message]);
end

% Clean up
fclose(arduinoObj);
delete(arduinoObj);
clear arduinoObj;
