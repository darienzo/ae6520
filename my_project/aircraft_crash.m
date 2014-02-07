function [value,isterminal,direction]=aircraft_crash(t,x)
if ~isempty(x)
    value = -x(9);
    isterminal = 1;
    direction = -1;
    if -x(9) <= 0
        disp(strcat('Aircraft crashed (altitude<0) at time',32,num2str(t)));
    end
end