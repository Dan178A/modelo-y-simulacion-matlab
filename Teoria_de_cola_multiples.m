% Parámetros del sistema
lambda = 6; % Tasa de llegada de vehículos
mu = 5; % Tasa de servicio
c = 4; % Número de servidores
K = 10; % Número máximo de vehículos en el sistema

% Probabilidad de que el sistema esté en estado i
pi = zeros(1, K+1);
pi(1) = 1;
for i = 2:c+1
    pi(i) = (lambda/mu)^(i-1) * pi(1);
end
for i = c+2:K+1
    pi(i) = (lambda/(c*mu))^(i-1) * pi(1);
end
pi(1) = 1 / sum(pi);

% Número promedio de vehículos en el sistema
L = sum(pi .* (0:K));

% Probabilidad de que un vehículo que llega tenga que esperar
P_wait = 1 - sum(pi(1:c+1));

% Gráfico de la distribución de probabilidad
figure;
bar(0:K, pi);
xlabel('Número de vehículos en el sistema');
ylabel('Probabilidad');
title('Distribución de probabilidad del número de vehículos en el sistema');

% Imprimir estadísticas
fprintf('Número promedio de vehículos en el sistema: %.2f\n', L);
fprintf('Probabilidad de que un vehículo que llega tenga que esperar: %.2f\n', P_wait);