clear;

m1 = 1.5; % mass of the wheel
m2 = 0.5; % mass o fthe flywheel
R1 = 0.15 ; % Radius of the wheel
h = 0.3; % height betweeen bthe the centers
R2 = 0.01; % Radius of the flywheel

% Equations
I_2 = (m2*R2^2)/2;
M_eff = m1*R1^2 + m2*(R1+h)^2 +I_2;
K = m1*R1 + m2*(R1+h);

%Conditions
theta0 = 30/360*2*pi;
theta1 = 0/360*2*pi;

%Controller constraints
Kp = 2.12; %6.12
Kd = 5; % 5  %1.0
KI = 0;  %20
T_d = Kd/Kp;
T_f = T_d/5;