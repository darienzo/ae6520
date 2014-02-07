%% Aircraft equations of motion
% Determine derivative of state variables based on aircraft flight
% dynamics
function x_dot = eom(t,x)
%%
% Based on Robert Stengel's Flight Dynamics slides:
% http://www.princeton.edu/~stengel/MAE331Lecture10.pdf
%
% Input:
%   Time t
%   State vector x:
%       x(1) = u
%       x(2) = v
%       x(3) = w
%       x(4) = p (roll-rate)
%       x(5) = q (pitch-rate)
%       x(6) = r (yaw-rate)
%       x(7) = xi (x in inertial frame)
%       x(8) = yi (y in inertial frame)
%       x(9) = zi (z in inertial frame)
%       x(10) = phi (roll)
%       x(11) = theta (pitch)
%       x(12) = psi (yaw)
%
% Output:
%  Time derivative of state vector x
%
% Calls:
%  atmos.m
%  dcm.m

global u OptParam g m Ixx Iyy Izz Ixy Ixz Iyz b S cbar xcg xcgref hE MAX_THRUST

g = 9.8;            % gravitational acceleration, m/s^2
m = 9295.44;        % mass, kg
Ixx = 12874.8;      % roll moment of inertia, kg*m^2
Iyy = 75673.6;      % pitch moment of inertia, kg*m^2
Izz = 85552.1;      % yaw moment of inertia, kg*m^2
Ixz = 1331.4;       % product moment of inertia, kg*m^2
Ixy = 0.0;          % product moment of inertia, kg*m^2
Iyz = 0.0;          % product moment of inertia, kg*m^2
b = 9.144;          % reference wing span, m
S = 27.87;          % reference wing area, m^2
cbar = 3.45;        % mean aerodynamic chord, m
xcg = 0.3;     % c.g. location, fraction of cbar
xcgref = 0.35;   % reference c.g. location, fraction of cbar
hE = 216.9;         % engine angular momentum, kg*m^2/s

thrust = u(6)*MAX_THRUST;

%%
% Get atmospheric data
wind = [0;0;0];
[rho,pres,temp,a] = atmos(x(9));
% [rho,pres,temp,mach,qbar] = atmos2(x(9),x(13));
% pres
% mach
% qbar

%%
% Find forces acting on aircraft
% Va = [x(1);x(2);x(3)] + wind;
% V = sqrt(Va(1).^2+Va(2).^2+Va(3).^2);
% alpha = atan2(Va(3),Va(1));
% beta = asin(Va(2)/V);
V = x(13);
alpha = x(14);
beta = x(15);
if isnan(beta)
    beta = 0;
end
mach = V/a;
qbar = 0.5*rho*V^2;

x(1) = V*cos(alpha)*cos(beta);
x(2) = V*sin(beta);
x(3) = V*sin(alpha)*cos(beta);

qbarS = qbar*S;

[Cx,Cy,Cz,Cl,Cm,Cn] = aerodata(alpha*180/pi,beta*180/pi,u(1)*180/pi, ...
    u(2)*180/pi,u(3)*180/pi,u(4)*180/pi,u(5)*180/pi,x(4),x(5),x(6),V);

X = (Cx*qbarS + thrust)/m;
Y = Cy*qbarS/m;
Z = Cz*qbarS/m;
L =	Cl*qbarS*b;
M =	Cm*qbarS*cbar;
N =	Cn*qbarS*b;

% X=0.4046;   Y=0;        Z=-5.0042;
% L=0;        M=-1027.3;   N=0;

%%
% Determine the time derivatives of the state variables
% Based on equations 3.6-19 to 3.6-39 from Stengel
u_d = X - g*sin(x(11)) + x(6)*x(2) - x(5)*x(3);
v_d = Y + g*sin(x(10))*cos(x(11)) - x(6)*x(1) + x(4)*x(3);
w_d = Z + g*cos(x(10))*cos(x(11)) + x(5)*x(1) - x(4)*x(2);

% p_d = (Izz*L + Ixz*N - (Ixz*(Iyy - Ixx - Izz)*x(4) + (Ixz^2 + ...
%     Izz*(Izz - Iyy))*x(6))*x(5))/(Ixx*Izz - Ixz^2);
% q_d = (M - (Ixx - Izz)*x(4)*x(6) - Ixz*(x(4)^2 - x(6)^2))/Iyy;
% r_d = (Ixz*L + Ixx*N + (Ixz*(Iyy - Ixx - Izz)*x(6) + (Ixz^2 + ...
%     Ixx*(Ixx - Iyy))*x(4))*x(5))/(Ixx*Izz - Ixz^2);
p_d = (Izz*L + Ixz*N - (Izz*(Izz - Iyy) + Ixz*Ixz)*x(5)*x(6) + ...
    Ixz*(Ixx-Iyy+Izz)*x(4)*x(5))/(Ixx*Izz - Ixz*Ixz);
q_d = (M + (Izz-Ixx)*x(4)*x(6) - Ixz*(x(4)*x(4)-x(6)*x(6)))/Iyy;
r_d = (Ixx*N + Ixz*L + (Ixx*(Ixx-Iyy)+Ixz*Ixz)*x(4)*x(5) - ...
    Ixz*(Ixx-Iyy+Izz)*x(5)*x(6))/(Ixx*Izz - Ixz*Ixz);

% HIB = dcm(x(10),x(11),x(12));
% y = HIB' * [x(1);x(2);x(3)];
% x_d = y(1);
% y_d = y(2);
% z_d = y(3);
x_d = x(1)*(cos(x(11))*cos(x(12))) + x(2)*(sin(x(10))*cos(x(12))* ...
    sin(x(11)) - cos(x(10))*sin(x(12))) + x(3)*(cos(x(10))* ...
    sin(x(11))*cos(x(12)) + sin(x(10))*sin(x(12)));
y_d = x(1)*(cos(x(11))*sin(x(12))) + x(2)*(sin(x(10))*sin(x(12))* ...
    sin(x(11)) + cos(x(10))*cos(x(12))) + x(3)*(cos(x(10))* ...
    sin(x(11))*sin(x(12)) - sin(x(10))*cos(x(12)));
z_d = x(1)*sin(x(11)) - x(2)*(sin(x(10))*cos(x(11))) - x(3)* ...
    (cos(x(10))*cos(x(11)));

phi_d = x(4) + (x(5)*sin(x(10)) + x(6)*cos(x(10)))*tan(x(11));
theta_d = x(5)*cos(x(10)) - x(6)*sin(x(10));
psi_d = (x(5)*sin(x(10)) + x(6)*cos(x(10)))*cos(x(11));

V_d = (x(1)*u_d + x(2)*v_d + x(3)*w_d)/x(13);
alpha_d = (x(1)*w_d - x(3)*u_d)/(x(1)*x(1) + x(3)*x(3));
beta_d = (v_d*x(13) - x(2)*V_d)/(x(13)*x(13)*cos(x(15)));

%%
% Build state derivative vector
x_dot = [u_d; v_d; w_d; p_d; q_d; r_d; x_d; y_d; z_d; phi_d; theta_d; psi_d;
    V_d; alpha_d; beta_d];