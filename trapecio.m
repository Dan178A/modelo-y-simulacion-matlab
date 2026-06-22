% Definir el tiempo de 0 a 300 segundos
t = 0:0.1:300;

% Definir la función de velocidad
v = 4*t - 2;

% Desplazamiento
desplazamiento = trapz(t, v) / 1000; % km

% Velocidad absoluta
v_abs = abs(4*t - 2);

% Distancia total
distancia_total = trapz(t, v_abs) / 1000; % km

% Crear gráfico de barras
labels = {'Desplazamiento', 'Distancia Total Recorrida'};
values = [desplazamiento, distancia_total];

bar(values);
set(gca, 'XTickLabel',labels);
ylabel('Kilómetros');
title('Desplazamiento y Distancia Total Recorrida');

% Ajustar los límites del eje y para agregar padding
ylim([0 max(values)*1.1]);  % Aumenta el límite superior en un 10%