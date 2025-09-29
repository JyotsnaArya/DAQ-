parpool open 2
parfor i = 1:2
    if i == 1
        function_speedometer()
    else i == 2
        function_speed_steering_angle_model()
    end
end