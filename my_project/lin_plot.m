%% Plot function for Linear Aircraft Simulator
function lin_plot(states, input_signal, deflection)
% This is the script to plot the output from the linear simulation

close all;

% Plot disturbance input values
figure()
hold on
plot(input_signal,'LineWidth',2);
plot(deflection*180/pi,'-.','LineWidth',2);
hold off
grid on
title('input signal and control surfaces (deg)')
legend('elevator command input','aileron command input','rudder command input', ...
    'elevator deflection','aileron deflection','rudder deflection')
xlabel('time (s)')
ylabel('input')

% Plot state data
figure()
title('Position relative to initial location')
subplot(1,2,1), plot3(states.Data(:,7),states.Data(:,8),states.Data(:,9), ...
    'LineWidth',2)
grid on
xlabel('x')
ylabel('y')
zlabel('z')
subplot(1,2,2), plot(states.Time,states.Data(:,7),'LineWidth',2), grid on
hold on
plot(states.Time,states.Data(:,8),'r','LineWidth',2)
plot(states.Time,states.Data(:,9),'g','LineWidth',2)
legend('north (m)','east (m)','altitude (m)')
hold off

figure()
subplot(2,3,1), plot(states.Time,states.Data(:,7),'LineWidth',2), grid on
xlabel('time (s)')
ylabel('x_i_n_e_r_t_i_a_l (north - m)')
subplot(2,3,2), plot(states.Time,states.Data(:,8),'LineWidth',2), grid on
xlabel('time (s)')
ylabel('y_i_n_e_r_t_i_a_l (east - m)')
subplot(2,3,3), plot(states.Time,states.Data(:,9),'LineWidth',2), grid on
xlabel('time (s)')
ylabel('z_i_n_e_r_t_i_a_l (altitude - m)')
subplot(2,3,4), plot(states.Time,states.Data(:,10)*180/pi,'LineWidth',2), grid on
xlabel('time (s)')
ylabel('phi (deg)')
subplot(2,3,5), plot(states.Time,states.Data(:,11)*180/pi,'LineWidth',2), grid on
xlabel('time (s)')
ylabel('theta (deg)')
subplot(2,3,6), plot(states.Time,states.Data(:,12)*180/pi,'LineWidth',2), grid on
xlabel('time (s)')
ylabel('psi (deg)')

figure()
Vt = sqrt(states.Data(:,1).^2+states.Data(:,2).^2+states.Data(:,3));
subplot(2,3,1), plot(states.Time,Vt,'LineWidth',2), grid on
xlabel('time (s)')
ylabel('velocity (m/s)')
subplot(2,3,2), plot(states.Time,atan2(states.Data(:,3),states.Data(:,1)), ...
    'LineWidth',2)
grid on
xlabel('time (s)')
ylabel('angle of attack (deg)')
subplot(2,3,3), plot(states.Time,asin(states.Data(:,2)*180/pi./Vt),'LineWidth',2)
grid on
xlabel('time (s)')
ylabel('side slip (deg)')
subplot(2,3,4), plot(states.Time,states.Data(:,4)*180/pi,'LineWidth',2), grid on
xlabel('time (s)')
ylabel('roll rate (deg/s)')
subplot(2,3,5), plot(states.Time,states.Data(:,5)*180/pi,'LineWidth',2), grid on
xlabel('time (s)')
ylabel('pitch rate (deg/s)')
subplot(2,3,6), plot(states.Time,states.Data(:,6)*180/pi,'LineWidth',2), grid on
xlabel('time (s)')
ylabel('yaw rate (deg/s)')

figure()
hold on
plot(states.Time,states.Data(:,5)*180/pi,'LineWidth',2)
plot(states.Time,states.Data(:,4)*180/pi,'g','LineWidth',2)
plot(states.Time,states.Data(:,2),'r','LineWidth',2)
hold off
grid on
xlabel('time (s)')
ylabel('response (deg/s or m/s)')
legend('pitch rate','roll rate','side velocity')