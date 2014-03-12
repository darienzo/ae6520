%% Get the Longitudinal/Lateral Directional Linear System
% Using the linear model, get the linearized system in the longitudinal and
% lateral directions.
% 
% Based on equations and demo from [1].
function [Flat,Glat,Flon,Glon] = directional_linsys(F,G,V,alpha,beta,axis)

%%
% Body Axis
% Longitudinal: X = [x,z,q,theta], U = [elevator, thrust, stabilator]
% Lateral: X = [
if axis == 'body'
    Flon = F([1,3,8,11],[1,3,8,11]);
    Glon = G([1,3,8,11],[1,6,4]);
    Flat = 0;
    Glat = 0;
elseif axis == 'stability'
    error('Stability axis not yet implemented.');
else
    error('Invalid axis.  Plese select from body or stability.');
end
