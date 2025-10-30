function [scores] = display_target(xPos, yPos, color)
    % Create figure and draw target
    hold on;
    axis equal; axis off;

    r = 0.61;

    % Draw concentric rings (outermost to innermost)
    colors = {'w','w','k','k','b','b','r','r','y','y'};
    for i = 1:10
        p = nsidedpoly(1000, 'Center', [0 0], 'Radius', r*(1 - 0.1*(i-1)));
        plot(p, 'FaceColor', colors{i}, 'FaceAlpha', 1);
    end

    % Compute distances for all shots
    distances = sqrt(xPos.^2 + yPos.^2);

    % Compute scores for each hit
    scores = 11 - ceil(10 *(distances) / r);

    % Clamp scores to valid range (1–10)
    scores(scores < 1) = 0;  % outside target → 0 points
    scores(scores > 10) = 10;

    % Plot all impact points
    plot(xPos, yPos, '*', 'MarkerSize', 10, 'LineWidth', 1.5, 'Color', color);

    % Title with total and individual scores
    totalScore = sum(scores);
    title(sprintf('User Total = %d', totalScore));

    % Optional axes labels
    xlabel('X Position (m)');
    ylabel('Y Position (m)');
    grid on;
end