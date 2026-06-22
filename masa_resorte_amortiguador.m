% Parámetros del sistema
m = 1350; % masa del vehículo (kg)
c = 600; % coeficiente de amortiguamiento (Ns/m)
k = 1500; % constante del resorte (N/m)

% Condiciones Iniciales
x0 = 0; % posición inicial
v0 = 20; % Velocidad inicial (m/s)

% Resolver las ecuaciones diferenciales
options = odeset('RelTol',1e-6,'AbsTol',1e-9);
[t,x] = ode45(@(t,x) vehicule_dynamics(t,x,m,c,k), [0 60], [x0 v0],options);

% Graficar los Resultados
figure;
subplot(2,1,1);
plot(t,x(:,1));
title('Posicion del Vehiculo Seguidor');
xlabel('Tiempo (s)');
ylabel('Posicion (m)');

subplot(2,1,2);
plot(t,x(:,2));
title('Velocidad del Vehiculo Seguidor');
xlabel('Tiempo (s)');
ylabel('Velocidad (m/s)');

function dxdt = vehicule_dynamics(t,x,m,c,k)
    % x(1) es la posicion, x(2) es la velocidad
    dxdt = zeros(2,1);
    dxdt(1) = x(2);

    % Simular un vehiculo lider que cambia su velocidad
    leader_speed = 20 + 5*sin(0.5*t);
    dxdt(2) = (-c*x(2) - k*(x(1) - leader_speed)) / m;
end
