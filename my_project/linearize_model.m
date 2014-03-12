%% Linearize the nonlinear model
% Using the nonlinear model, get the Jacobian so that linear state and
% control matrices may be computed and saved.
% 
% Based on equations and demo from [1].
function xdot_tot = linearize_model(t_tot,x_tot)

global u

x = x_tot(1:15);
u = x_tot(16:21);

xdot = eom(t_tot,x);
xdot_tot = [xdot;0;0;0;0;0;0];