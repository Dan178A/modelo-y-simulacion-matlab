% Datos. de tiempo y velocidad
tiempo = [0, 2, 4, 6, 8, 10];
velocidad = [0, 10, 20, 30, 40, 50];

% Interpolación de la velocidad
tiempo_interp = 0:0.1:10;
velocidad_interp = interp1(tiempo, velocidad, tiempo_interp, 'spline');

% Extrapolación de la velocidad
tiempo_extrap = 0:0.1:12;
velocidad_extrap = interp1(tiempo, velocidad, tiempo_extrap, 'spline', 'extrap');

% Cálculo de la aceleración como la derivada de la velocidad
aceleracion_interp = diff(velocidad_interp) ./ diff(tiempo_interp);
aceleracion_extrap = diff(velocidad_extrap) ./ diff(tiempo_extrap);

% Gráficos
figure
subplot(2, 1, 1)
plot(tiempo, velocidad, 'o', tiempo_interp, velocidad_interp, '-', tiempo_extrap, velocidad_extrap, '--')
title('Velocidad vs. Tiempo')
xlabel('Tiempo (s)')
ylabel('Velocidad (m/s)')
legend('Datos', 'Interpolación', 'Extrapolación')

subplot(2, 1, 2)
plot(tiempo_interp(1:end-1), aceleracion_interp, '-', tiempo_extrap(1:end-1), aceleracion_extrap, '--')
title('Aceleración vs. Tiempo')
xlabel('Tiempo (s)')
ylabel('Aceleración (m/s^2)')
legend('Interpolación', 'Extrapolación')