function [value,isterminal,direction]=events(t,x)
global opt_param last_reset ACTIVECONTROL
if ~isempty(x)
    value = [x(9),round(mod(t(end),1))];
    isterminal = [1,0];
    direction = [-1,0];
    if x(9) <= 0
        disp(strcat('Aircraft crashed (altitude<0) at time',32,num2str(t)));
    end
    if ACTIVECONTROL && t(end)>2 && round(mod(t(end),5))==0 && round(t(end))~=last_reset
        disp(strcat('resetting trim at time',32,num2str(t)));

        InitParam = opt_param;
        [opt_param,J,ExitFlag,Output] = fminsearch('trim',InitParam)
        last_reset = round(t(end));
    end
end