clc;clear;close all;
flag = 0;

Archer1=load('Archer1.mat');
Archer2=load('Archer2.mat');

A1 = Archer1.angs;
v1 = Archer1.mags;
x1 = Archer1.xdots;

A2 = Archer2.angs;
v2 = Archer2.mags;
x2 = Archer2.xdots;

vx1=x1;
vy1=v1.*sind(A1);
vz1=v1.*cosd(A1);

vx2=x2;
vy2=v2.*sind(A2);
vz2=v2.*cosd(A2);

for i=1:12
[xpos1(i,:),ypos1(i,:),zpos1(i,:)] = compute_flight(vx1(i),vy1(i),vz1(i),flag);
end
for i=1:12
[xpos2(i,:),ypos2(i,:),zpos2(i,:)] = compute_flight(vx2(i),vy2(i),vz2(i),flag);
end


% Display targets using final landing points
target = figure;
subplot(1,2,1);
score1 = display_target(xpos1(:,end), ypos1(:,end), 'g');
final1 = sum(score1);
title(['Archer 1, Total Score: ' num2str(final1)])

subplot(1,2,2);
score2 = display_target(xpos2(:,end), ypos2(:,end), 'b');
final2 = sum(score2);
title(['Archer 2, Total Score: ' num2str(final2)]);


trajectories = figure;

% --- Archer 1 ---
subplot(1,2,1);
hold on;
rectangle("Position", [70 -1.22/2 1.5 1.22])
plot(zpos1', ypos1', '>');
xlabel('Z Position');
ylabel('Y Position');
axis([0,70,-2,2]);

subplot(1,2,2);
hold on;
rectangle("Position", [70 -1.22/2 1.5 1.22]);
plot(zpos2', ypos2', '>');
xlabel('Z Position');
ylabel('Y Position');
axis([0,70,-2,2]);

if final1 > final2
    figure(target);
    sgtitle(target, 'Archer 1 wins competition!');
    figure(trajectories);
    sgtitle('Archer 1 wins the competition!');
elseif final2 > final1
    figure(target);
    sgtitle('Archer 2 wins the competition!');
    figure(trajectories);
    sgtitle('Archer 2 wins the competiton!')
end
