tiempo_final = 30; %segundos
dt = 0.1;

% condiciones iniciales para el vehiculo1

posicion1 = 0;
velocidad1 = 0;
aceleracion1 = 3;

% ``` Vehiculo 2

posicion2 = 0;
velocidad2 = 0;
aceleracion2 = 1.5;

% Preparacion de la figura para la simulacion

figure;
grid on;
xlabel('tiempo (s)');
ylabel('Posicion (m)');
hold on;

% for simulacion
for t = 0:dt:tiempo_final
    % Actualizar Posiciones y Velocidades
    posicion1 = posicion1 + velocidad1 * dt;
    velocidad1 = velocidad1 + aceleracion1 * dt;

    posicion2 = posicion2 + velocidad2 * dt;
    velocidad2 = velocidad2 + aceleracion2 * dt;

    % Graficar
    plot(t,posicion1,'ro');
    plot(t,posicion2,'bo');
    drawnow;
end


hold off;
title('Trayectoria de dos vehiculos');
legend('Vehiculo 1','Vehiculo 2')