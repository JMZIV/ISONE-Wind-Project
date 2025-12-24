P = readmatrix("LoadAverage.csv");   % size [8 x 96]

avgP = sum(P, 1);        % average across 8 rows
future = avgP * 1.15;
futureplus = avgP * 1.30;
futureextr = avgP * 1.50;

plot(avgP, 'LineWidth', 2, 'Color', 'k');      % blue
hold on;
plot(future, 'LineWidth', 2, 'Color', 'g');    % green
plot(futureplus, 'LineWidth', 2, 'Color', 'r');% magenta
plot(futureextr, 'LineWidth', 2, 'Color', 'm');% red
xlim([0,96])
xticks(0:4:96);
hold off;

xlabel('Hours');
ylabel('Average Load of Entire System (MW)');
title('Current and Future Load Scenarios');
legend('Current','2030 Control','2030 Plus','2030 Extreme', 'Location','southeast');
grid on;
