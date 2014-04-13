%% Main function for Aircraft Simulator
function main(USETRIM,ACTIVECONTROL,ANIMATE,PLOT,el0,ail0,rud0,dLEF0, ...
    alpha0,thrust0,vel0,alt0,TRIM_COND,trim_inp,tend)
% This is the script to run the simulation
%
% References:
%   [1] Stengel, Robert F., <i>Flight Dynamics.</i> Princeton University
%       Press, Princeton, NJ, 2004.
%   [2] Sonneveldt, Lars. "Nonlinear F-16 Model Description," Faculty of
%       Aerospce Engineering, Delft University of Technology, 2006.
%   [3] Nguyen, L. T., Ogburn, M. E., Gilbert, W. P., Kibler, K. S., Brown,
%       P. W., and Deal, P., "Simulator Study of Stall/Post-Stall
%       Characteristics of a Fighter Airplane with Relaxed Longitudinal Static
%       Stability," NASA TP-1538, Dec. 1979.
%   [4] Aerodynamic data from [3] was typed in the input files from 
%       http://www.aem.umn.edu/people/faculty/balas/darpa_sec/SEC.Software.html#F16Manual
%   [5] Fox, M. C., and Forrest, D. K., "Supersonic Aerodynamic
%       Characteristics of an Advanced F-16 Derivative Aircraft Configuration,"
%       NASA TP-3355, Jun. 1993.

% set(findall(0,'type','figure'), 'HandleVisibility', 'off');
close all;
% clear all;
clc;

global u x V trim_hist opt_param last_reset RETRIM
global MAX_THRUST R_phi R_theta R_psi

if ACTIVECONTROL
    RETRIM = true;
else
    RETRIM = false;
end
% USETRIM = 1;
% ACTIVECONTROL = 0;
% ANIMATE = 1;
% PLOT = 1;
% Trim condition (1=straight and level, 2=const. roll, 3=const. pull-up,
% 4=const. turn)
% TRIM_COND = 4;
LINEAR = 0;

MAX_THRUST = 106000;    % N

% Initial values now provided in input gui
% thrust0 = 0.3192;
% el0 = -1.1588       *pi/180;
% ail0 = -0.10948     *pi/180;
% rud0 = -0.055723     *pi/180;
% alpha0 = -0.47373 *pi/180;
% dLEF0 = 0           *pi/180;
% vel0 = 499.99392;

% Set rotation rates to optimize to (deg/s)
R_phi = 2;  R_theta = 10;   R_psi = 10;
switch TRIM_COND
    case 1
        p = 0;  q = 0;  r = 0;
        LINEAR = 1;
        InitParam = [0;0;0;0;0.5;1.7*pi/180];
    case 4
        p = trim_inp;   q = 0;  r = 0;
        R_phi = 0;
        InitParam = [-0.0234;-0.0014;0.0003;-0.0117;0.0817;0.0254];
    case 3
        p = 0;  q = trim_inp;   r = 0;
        R_theta = 0;
        InitParam = [-1.5;0;0;0;0.2;0.5*pi/180];
    case 2
        p = 0;  q = 0;  r = trim_inp;
        R_psi = 0;
        InitParam = [0;0;0;0;0.5;0.4*pi/180];
end

if vel0 > 400
    InitParam = [-0.0202;-0.0019;-9.7255e-4;0;0.3192;-0.0083];
end

%% State initial conditions
x0(1) = vel0*cos(alpha0);
x0(2) = 0;
x0(3) = vel0*sin(alpha0);
x0(4) = p;
x0(5) = q;
x0(6) = r;
x0(7) = 0;
x0(8) = 0;
x0(9) = alt0;
x0(10) = 0;
x0(11) = alpha0;
x0(12) = 0;
x0(13) = sqrt(x0(1)^2+x0(2)^2+x0(3)^2);     %V
x0(14) = x0(11);                            %alpha
x0(15) = asin(x0(2)/x0(13));                %beta

x = x0;

%% Control initial conditions - dh,da,dr,dsb,dlef,throttle
u0(1) = el0;
u0(2) = ail0;
u0(3) = rud0;
u0(4) = 0;
u0(5) = dLEF0;
u0(6) = thrust0;

u = u0;

if USETRIM
    trim_hist = [];
    [opt_param,J,ExitFlag,Output] = fminsearch('trim',InitParam);
    last_reset = 0;
    u = [opt_param(1) opt_param(2) opt_param(3) u(4) opt_param(4) opt_param(5)];
    opt_param
    x0 = [V*cos(opt_param(6)) x(2) V*sin(opt_param(6)) x(4) x(5) x(6) x(7) x(8) ...
        x(9) x(10) opt_param(6) x(12) x(13) opt_param(6) x(15)]
else
    x0 = [x(13)*cos(alpha0) x(2) x(13)*sin(alpha0) x(4) x(5) x(6) x(7) x(8) ...
        x(9) x(10) alpha0 x(12) x(13) alpha0 x(15)];
end

%% Linearize
t0 = 0;
if LINEAR
    thresh = 0.1*ones(21,1);
    x_tot = [x';u'];
    xdot_tot = linearize_model(t0,x_tot);
    [dFdX,fac] = numjac('linearize_model',t0,x_tot,xdot_tot,thresh,[],0);
    A = dFdX(1:15,1:15);
    B = dFdX(1:15,16:21);
    C = eye(15);
    D = zeros(15,6);
    save ('SSmatrix','A','B','C','D')
end

%% Simulation
tstart = tic;
% tend = 200;                               % Provided in input gui
tspan = [t0:0.1:tend];
opts = odeset('Events',@ode_events);
[t,x,te,xe] = ode45(@eom,tspan,x0,opts);

toc(tstart)

%% Plot
if PLOT
    if USETRIM
        figure()
        subplot(1,2,1), plot(trim_hist(7,:),'LineWidth',2)
        grid on
        title('Cost History')
        xlabel('iteration number')
        ylabel('cost')
        subplot(1,2,2), plot(trim_hist(1,:)*180/pi,'LineWidth',2)
        hold on
        plot(trim_hist(2,:)*180/pi,'r','LineWidth',2)
        plot(trim_hist(3,:)*180/pi,'g','LineWidth',2)
        plot(trim_hist(4,:)*180/pi,'m','LineWidth',2)
        plot(trim_hist(5,:)*100,'c','LineWidth',2)
        plot(trim_hist(6,:)*180/pi,'k','LineWidth',2)
        hold off
        grid on
        title('Trim History')
        xlabel('iteration number')
        ylabel('trim value (deg or %)')
        legend('elevator','ailerons','rudder','LEF','throttle','pitch angle')
    end
    figure()
    subplot(1,2,1), plot3(x(:,7),x(:,8),x(:,9),'LineWidth',2)
        grid on
        xlabel('x')
        ylabel('y')
        zlabel('z')
    subplot(1,2,2), plot(t,x(:,7),'LineWidth',2), grid on
        hold on
        plot(t,x(:,8),'r','LineWidth',2)
        plot(t,x(:,9),'g','LineWidth',2)
        xlim([0 tend])
        legend('north (m)','east (m)','altitude (m)')
        xlabel('time (s)')
        ylabel('position (m)')
        hold off

    figure()
    subplot(2,3,1), plot(t,x(:,7),'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('x_i_n_e_r_t_i_a_l (north - m)')
    subplot(2,3,2), plot(t,x(:,8),'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('y_i_n_e_r_t_i_a_l (east - m)')
    subplot(2,3,3), plot(t,x(:,9),'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('z_i_n_e_r_t_i_a_l (altitude - m)')
    subplot(2,3,4), plot(t,x(:,10)*180/pi,'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('phi (deg)')
    subplot(2,3,5), plot(t,x(:,11)*180/pi,'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('theta (deg)')
    subplot(2,3,6), plot(t,x(:,12)*180/pi,'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('psi (deg)')

    figure()
    Vt = sqrt(x(:,1).^2+x(:,2).^2+x(:,3));
    subplot(1,3,1), plot(t,Vt,'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('velocity (m/s)')
    subplot(1,3,2), plot(t,atan2(x(:,3),x(:,1))*180/pi,'LineWidth',2)
        grid on
        xlabel('time (s)')
        ylabel('angle of attack (deg)')
    subplot(1,3,3), plot(t,asin(x(:,2)./Vt)*180/pi,'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('side slip (deg)')
        
    figure()
    subplot(2,3,1), plot(t,x(:,1),'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('u (m/s)')
    subplot(2,3,2), plot(t,x(:,2),'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('v (m/s)')
    subplot(2,3,3), plot(t,x(:,3),'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('w (m/s)')
    subplot(2,3,4), plot(t,x(:,4)*180/pi,'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('roll rate (deg/s)')
    subplot(2,3,5), plot(t,x(:,5)*180/pi,'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('pitch rate (deg/s)')
    subplot(2,3,6), plot(t,x(:,6)*180/pi,'LineWidth',2), grid on
        xlabel('time (s)')
        ylabel('yaw rate (deg/s)')
        
    set(findall(gcf,'type','text'),'FontSize',10)
end

%% Animate
if ANIMATE
    % Check for Aerospace Toolbox
    if cellfun(@(f) license('test',f),{'Aerospace_Toolbox'})
        h = Aero.Animation;
        h.FramesPerSecond = 10;
        h.TimeScaling = 5;
        idx = h.createBody('falcon.ac','Ac3d');
        simdata = [t,x(:,7),x(:,8),x(:,9),x(:,10),x(:,11),x(:,12)];
        h.Bodies{1}.TimeSeriesSource = simdata;
        h.Camera.PositionFcn = @staticCameraPosition;
        h.show();
%         h.VideoRecord = 'on';
%         h.VideoQuality = 50;
%         h.VideoCompression = 'Motion JPEG AVI';
%         h.VideoFilename = 'aerosim_animation';
        h.play();
%         h.VideoRecord = 'off';
    else
        warning(strcat('Aerospace Toolbox license missing.  It is', ...
            ' required to view animation.'));
    end
end

%% Save data to base workspace
assignin('base','t',t);
assignin('base','x',x);
assignin('base','trim_hist',trim_hist);
assignin('base','opt_param',opt_param);