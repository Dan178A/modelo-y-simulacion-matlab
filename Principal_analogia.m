% parametros del sistema

m = 1; % masa (kg)
b = 0.5; % coeficiente de amortiguamiento (Ns/m)
k = 2; % constante del resorte (N/m)

% Condiciones Iniciales
x0 = 1; % posicion inicial
v0 = 0; % Velocidad inicial (m/s)

% Tiempo de Simulacion
tspan = [0 10]; % desde t=0 hasta t=10

% Definicion de las ecuaciones de movimiento
ode = @(t,y) [y(2); -(b/m) * y(2) + -(k/m) * y(1)];


% Resolucion de las ecuaciomes de movimiento
[t , y] = ode45(ode,tspan,[x0 v0]);

% Visualizacion de la posicion en funcion del tiempo
figure;
plot(t,y(:,1),'b','LineWidth',2);
xlabel('Tiempo (s)');
ylabel('Posicion (m)');
title("Posicion vs Tiempo del Sistema Masa-Recorte-Amortiguador");

% Visualizacion de la posicion en funcion del tiempo
figure;
plot(t,y(:,2),'b','LineWidth',2);
xlabel('Tiempo (s)');
ylabel('Posicion (m/s)');
title("Velocidad vs Tiempo del Sistema Masa-Recorte-Amortiguador");


