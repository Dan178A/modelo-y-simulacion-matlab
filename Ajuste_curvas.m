% Datos: hora del día y tráfico vehicular
horas_dia = [6, 7, 8, 9, 10, 11, 12];
trafico = [80, 120, 160, 200, 240, 280, 320];  % Datos ficticios

% Modelo de regresión lineal
coeficientes = polyfit(horas_dia, trafico, 1);

% Predicciones
horas_prediccion = linspace(6, 12, 100);
trafico_predicho = polyval(coeficientes, horas_prediccion);

% Graficar
figure
plot(horas_dia, trafico, 'o', 'MarkerSize', 10)
hold on
plot(horas_prediccion, trafico_predicho, '-r', 'LineWidth', 2) % Graficar a línea de regresión
xlabel('Hora del día')
ylabel('Tráfico vehicular')
title('Regresión lineal de tráfico vehicular')
legend('Datos', 'Línea de regresión', 'Location', 'northwest')
grid on
hold off

% Interpretación de resultados
disp('Coeficientes del modelo de regresión lineal:')
disp(['Pendiente (coeficiente 1): ', num2str(coeficientes(1))])
disp(['Término independiente (coeficiente 2): ', num2str(coeficientes(2))])