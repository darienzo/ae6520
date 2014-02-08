function J = trim(opt_param)

global x u V trim_hist R_phi R_theta R_psi

weight = [0 0 0 10 10 10 0 0 5 10 10 10 R_phi R_theta R_psi];
R = diag(weight);
 
% Keep values within limits
if opt_param(1)>25*pi/180
    opt_param(1) = 25*pi/180;
elseif opt_param(1)<-25*pi/180
    opt_param(1) = -25*pi/180;
end
if opt_param(2)>21.5*pi/180
    opt_param(2) = 21.5*pi/180;
elseif opt_param(2)<-21.5*pi/180
    opt_param(2) = -21.5*pi/180;
end
if opt_param(3)>30*pi/180
    opt_param(3) = 30*pi/180;
elseif opt_param(3)<-30*pi/180
    opt_param(3) = -30*pi/180;
end
if opt_param(4)>25*pi/180
    opt_param(4) = 25*pi/180;
elseif opt_param(4)<-25*pi/180
    opt_param(4) = -25*pi/180;
end
if opt_param(5)>1.0
    opt_param(5) = 1.0;
elseif opt_param(5)<0.0
    opt_param(5) = 0.0;
end
if opt_param(6)>90*pi/180
    opt_param(6) = 90*pi/180;
elseif opt_param(6)<-20*pi/180
    opt_param(6) = -20*pi/180;
end

% Optimization Vector:
%	1 = Horizontal Stabilizer, rad
%   2 = Ailerons, rad
%   3 = Rudder, rad
%   4 = LEF, rad
%	5 = Throttle, %
%	6 = Pitch Angle, rad

V = x(13);
u = [opt_param(1) opt_param(2) opt_param(3) u(4) opt_param(4) opt_param(5)];
x = [V*cos(opt_param(6)) x(2) V*sin(opt_param(6)) x(4) x(5) x(6) x(7) x(8) ...
    x(9) x(10) opt_param(6) x(12) V opt_param(6) x(15)];

xdot = eom(1,x);
xCost = xdot;
J = xCost'*R*xCost;
cost = [opt_param;J];
trim_hist = [trim_hist cost];