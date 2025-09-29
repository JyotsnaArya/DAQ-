% Load CSV data
data = readtable('DataXY.csv'); % Replace with your actual file path

% Normalize X and Y points
normalized_x = (data.X - min(data.X)) / (max(data.X) - min(data.X));
normalized_y = (data.Y - min(data.Y)) / (max(data.Y) - min(data.Y));

% Create a continuous line plot with a heat map using scatter plot
figure;
scatter(normalized_x, normalized_y,'filled');

% Set axis labels and title
title('generated track');
