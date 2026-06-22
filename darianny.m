% Definir un rango de valores para la tasa de llegadas (λ)
lambda_values = 100:10:1000;

% Inicializar vectores para almacenar los resultados
rho_values = zeros(size(lambda_values));
L_values = zeros(size(lambda_values));
W_values = zeros(size(lambda_values));

% Definir el valor de mu. Asegúrate de que este valor sea el correcto para tu análisis.
mu = 1; % Ejemplo: mu es una constante, ajusta este valor según sea necesario.

% Calcular los valores para cada tasa de llegadas
for i = 1:length(lambda_values)
    lambda = lambda_values(i);
    % Calcular la utilización del sistema
    rho_values(i) = lambda / mu;

    % Calcular el número esperado de clientes en el sistema
    L_values(i) = rho_values(i) / (1 - rho_values(i));

    % Calcular el tiempo de espera en el sistema
    W_values(i) = L_values(i) / lambda;
end

% Graficar las relaciones
figure;
subplot(3,1,1);
plot(lambda_values, rho_values, 'r', 'LineWidth', 2);
xlabel('Tasa de llegadas (\lambda)');
ylabel('Utilización del sistema (\rho)');
title('Utilización del sistema vs Tasa de llegadas');

subplot(3,1,2);
plot(lambda_values, L_values, 'b', 'LineWidth', 2);
xlabel('Tasa de llegadas (\lambda)');
ylabel('Número esperado de clientes en el sistema (L)');
title('Número esperado de clientes en el sistema vs Tasa de llegadas');

subplot(3,1,3);
plot(lambda_values, W_values, 'g', 'LineWidth', 2);
xlabel('Tasa de llegadas (\lambda)');
ylabel('Tiempo de espera en el sistema (W)');
title('Tiempo de espera en el sistema vs Tasa de llegadas');

% Ajustar el tamaño de la figura
set(gcf, 'Position', [100, 100, 800, 800]);
