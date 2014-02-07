function [value,isterminal,direction]=reset_trim(t,x)
if ~isempty(x)
    value = round(mod(t(end),1));
    isterminal = 0;
    direction = 0;
    if value == 0
        disp(strcat('resetting trim at time',32,num2str(t)));
        
    InitParam = OptParam;
    [OptParam,J,ExitFlag,Output] = fminsearch('trim',InitParam)
    end
end