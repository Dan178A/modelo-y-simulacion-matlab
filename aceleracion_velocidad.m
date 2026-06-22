% Variables Simbolicas
syms t

% Funciones de velocidad para los vehiculos A y B

v_A = 3*t^2 + 5 ;
v_B = 2*t + 3;

% Calculo de derivada de cada funcion de velocidad para obtener la
% aceleracion
a_A = diff(v_A,t);
a_B = diff(v_B,t);

% Grafico de funciones de velocidada

figure;
fplot(v_A,[0,10],'b','LineWidth',2);
hold on;
fplot(v_B,[0,10],'r--','LineWidth',2);
title("Velocidad de los Vehiculos A y B vs Tiempo");
xlabel('Tiempo (s)');
ylabel('Velocidad (m/s)');
legend('Velocidad del Vehiculos A', 'Velocidad del Vehiculo B');
hold off;

% Grafico de las funciones de aceleracion
figure;
fplot(a_A,[0,10],'b','LineWidth',2);
hold on;
fplot(a_B,[0,10],'r--','LineWidth',2);
title("Aceleracion de los Vehiculos A y B vs Tiempo");
xlabel('Tiempo (s)');
ylabel('Aceleracion (m/s)');
legend('Aceleracion del Vehiculos A', 'Aceleracion del Vehiculo B');
hold off;
