%part 1 shoot_arrow to assess point value of shot on target
vel = input('Enter speed magnitude (m/s)');
theta = input('Enter Angle theta (deg)');
d1gtitle = 'Arrow input'; %title of textbox

%assume shooter has perfect aim
vx = 0;
vy = vel*sind(theta);
vz = vel*cosd(theta);

%call the function compute_flight (1 is to show three stacked subplots)
[xpos, ypos, zpos] = compute_flight(vx, vy, vz, 0); %plotflag = 0

%find positions
x_final = xpos(end);
y_final = ypos(end);

% show target and score
figure;
color = 'green';
score = display_target(x_final, y_final, color); %green in part 1

title(sprintf('You scored: %d', score));

%what to show if hits bullseye
if score == 10
    msgbox('bulleye!');
end

distance_from_center = sqrt(x_final^2 + y_final^2);
%command-window output
if distance_from_center > 61
    fprintf('Your arrow did not hit the target.\n');
else
    fprintf('Your arrow hit the target:\n');
    fprintf('x: %.2f m\n', x_final);
    fprintf('y: %.2f m\n', y_final);
    fprintf('Score: %d\n', score);
end
