% Definir parámetros del modelo
num_simulaciones = 1000;
num_vehiculos = 220;
velocidad_media = 80; % km/h
desviacion_velocidad = 10; % km/h
num_vehiculos_hora_pico = 330;  % Aumento de vehículos durante la hora pico
probabilidad_hora_pico = 0.25;  % Probabilidad de que sea hora pico

% Inicializar lista para almacenar resultados
resultados_simulacion = zeros(1, num_simulaciones);

% Ejecutar la simulación
for i = 1:num_simulaciones
    % Determinar si es hora pico
    es_hora_pico = rand() < probabilidad_hora_pico;

    % Ajustar el número de vehículos en función de si es hora pico
    if es_hora_pico
        num_vehiculos_simulacion = num_vehiculos_hora_pico;
    else
        num_vehiculos_simulacion = num_vehiculos;
    end

    % Generar velocidades aleatorias para los vehículos
    velocidades = velocidad_media + desviacion_velocidad.*randn(1, num_vehiculos_simulacion);

    % Test de la simulación
    tiempo_viaje_promedio = mean(velocidades) / 60; % Convertir a horas

    % push de los resultados a la lista
    resultados_simulacion(i) = tiempo_viaje_promedio;
end

% Analizar los resultados
media_tiempo_viaje = mean(resultados_simulacion);
desviacion_tiempo_viaje = std(resultados_simulacion);

disp(['Tiempo de viaje promedio: ', num2str(media_tiempo_viaje), ' horas'])
disp(['Desviación estándar del tiempo de viaje: ', num2str(desviacion_tiempo_viaje), ' horas'])

% Plot de histograma de los resultados
histogram(resultados_simulacion, 30)
title('Distribución de los Resultados de la Simulación Monte Carlo')
xlabel('Valor del Resultado') % x-axis: Representa el tiempo de viaje promedio en horas
ylabel('Frecuencia') % y-axis: Representa la frecuencia de cada valor

% Mostrar el gráfico
grid on