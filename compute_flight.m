function [xpos, ypos,zpos] = compute_flight(vx, vy, vz, plotflag)
%compute_flight function
%plot flag either 0 or 1
%xpos,ypos,zpos are 1D arrays of x/y/z position over time

g = 9.81;
%constant 

%compute to find time to hit target using z-position given
t_hit = 70/vz; %using kinematics

%time points linearly spaced from 0 to 100
t = linspace(0, t_hit, 100);

%compute positions (x,y,z) over time
xpos = vx.*t;
ypos = vy.*t-.5*g.*t.^2;
zpos = vz.*t;

%plot if plotflag set to 1
if plotflag == 1
    figure('Name', 'Arrow Trajectories');
tiledlayout(3, 1); % 3 rows, 1 column
end
% Plot x positions
subplot(3,1,1);
plot(t, xpos, 'r');
title('X Position Over Time');
xlabel('Time (s)');
ylabel('X Position (m)');
grid on;

% Plot y positions
subplot(3,1,2);
plot(t, ypos, 'g');
title('Y Position Over Time');
xlabel('Time (s)');
ylabel('Y Position (m)');
grid on;

% Plot z positions
subplot(3,1,3);
plot(t, zpos, 'b');
title('Z Position Over Time');
xlabel('Time (s)');
ylabel('Z Position (m)');
grid on;

%final positions 
xposf = vx*t_hit;
yposf = vy*t_hit;
zposf = vz*t_hit;
end


