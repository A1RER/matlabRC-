%% 绘制u1和u2的相位关系图（仅需输入相位差Δφ）
% ====================== 仅需修改这几个参数 ======================
f = 500;           % 信号频率，单位Hz（根据你的实验值改，比如1kHz）
delta_phi = 72;   % 相位差Δφ=φu2-φu1，单位°（核心参数！替换成你的实验值）
A1 = 3;            % u1的幅值，单位V（比如5V，按实验值改）
A2 = 0.306;          % u2的幅值，单位V（按实验值改）
% ==============================================================

% 时间轴：生成2个周期的时间点（步长小，波形平滑）
t_period = 1/f;                % 单个周期的时间
t = linspace(0, 2*t_period, 1000);  % 显示2个周期，便于观察相位差

% 定义波形：u1设为参考（相位0），u2根据Δφ计算
u1 = A1 * sin(2*pi*f*t);                  % u1: 相位0（参考）
u2 = A2 * sin(2*pi*f*t + deg2rad(delta_phi));  % u2: 相位=Δφ（直接用你的相位差）

%% 绘图（自动标注Δφ，无需额外设置）
figure('Color','white');
plot(t*1000, u1, 'r-', 'LineWidth',1.5, 'DisplayName','u₁ (参考)');
hold on;
plot(t*1000, u2, 'b--', 'LineWidth',1.5, 'DisplayName','u₂');

% 标题/坐标轴（自动显示你输入的Δφ）
title(sprintf('u₁与u₂的相位关系图 (Δφ=φu₂-φu₁=%.1f°)', delta_phi), 'FontSize',12);
xlabel('时间 t (ms)', 'FontSize',10);
ylabel('电压 (V)', 'FontSize',10);

% 辅助元素：网格、图例、0V基准线
grid on;
legend('Location','best');
yline(0, 'k-', 'LineWidth',0.8);  % 0V基准线

% 醒目标注相位差（方便看）
text(max(t*1000)*0.5, max([u1,u2])*0.8, ...
     sprintf('Δφ = %.1f°', delta_phi), ...
     'FontSize',11, 'Color','black', 'FontWeight','bold');