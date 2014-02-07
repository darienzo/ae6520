%% F16 properties during subsonic flight
% Based on information from [2]
% Equations from [1] and [3]
function [CD,CL,CY,Cl,Cm,Cn,thrust] = f16subsonic(x,u,mach,alpha,beta)

global m Ixx Iyy Izz Ixy Ixz Iyz b S cbar xcg xcgr hE

m = 6295.44;        % mass, kg
Ixx = 12874.8;      % roll moment of inertia, kg*m^2
Iyy = 75673.6;      % pitch moment of inertia, kg*m^2
Izz = 85552.1;      % yaw moment of inertia, kg*m^2
Ixz = 1331.4;       % product moment of inertia, kg*m^2
Ixy = 0.0;          % product moment of inertia, kg*m^2
Iyz = 0.0;          % product moment of inertia, kg*m^2
b = 9.144;          % reference wing span, m
S = 27.87;          % reference wing area, m^2
cbar = 3.45;        % mean aerodynamic chord, m
xcg = 0.3*cbar;     % c.g. location, m
xcgr = 0.35*cbar;   % reference c.g. location, m
hE = 216.9;         % engine angular momentum, kg*m^2/s

