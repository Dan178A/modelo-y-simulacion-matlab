m = 1500;
c = 300;
k = 20000;

x0 = 0;
v0 = 20;

options = odeset('RelTol',1e-6,'AbsTol',1e-9);
[t, x] = ode45(@(t,x) vehicle_dynamics (t, x, m, c, k), [0 60], [x0 v0], options);

figure;
subplot(2,1,1);
plot(t, x(:,1));
title('Posicion del vehiculo Seguidor');
xlabel('Tiempo (s)');
ylabel('Posicion (m)');

subplot(2,1,2);
plot(t, x(:,2));
title('Velocidad del vehiculo Seguidor');
xlabel('Tiempo (s)');
ylabel('Velocidad (m/s)');

function dxdt = vehicle_dynamics(t, x, m, c, k)
    
    dxdt = zeros(2, 1);
    dxdt(1) = x(2);
    
    leader_speed = 20 + 5*sin(0.5*t);
    dxdt(2) = (-c*x(2) - k*(x(1) - leader_speed)) / m;
end