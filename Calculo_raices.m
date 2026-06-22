% Constante relacionada con el tráfico vehicular
C = 75000;  % Valor ficticio

% Valor inicial para el flujo de tráfico
Q0 = 220;

% Tolerancia para la convergencia del método de Newton-Raphson
tolerancia = 1e-6;

% Número máximo de iteraciones
maxIter = 100;

% Definir la función f(Q)
f = @(Q) Q.^2 - C;

% Método de Newton-Raphson
Q = Q0;
iter = 0;
while true
    % Actualizar Q usando la fórmula de Newton-Raphson
    Qnext = Q - (Q.^2 - C) ./ (2*Q);
    
    % Verificar la convergencia
    if abs(Qnext - Q) < tolerancia
        break
    end
    
    % Actualizar Q
    Q = Qnext;
    
    % Incrementar el contador de iteraciones
    iter = iter + 1;
    
    % Verificar si se ha excedido el número máximo de iteraciones
    if iter > maxIter
        disp('Se excedió el número máximo de iteraciones')
        break
    end
end

% Imprimir la raíz encontrada y el número de iteraciones
disp(['La raíz encontrada es: ', num2str(Q)])
disp(['Número de iteraciones: ', num2str(iter)])

% Valores de Q para la gráfica
Q_vals = linspace(0, 500, 1000);

% Graficar la función y la raíz encontrada
plot(Q_vals, f(Q_vals))
hold on
plot(Q, f(Q), 'ro')
xlabel('Flujo de tráfico (Q)')
ylabel('f(Q)')
title('Método de Cálculo de raíces del tráfico vehicular')
grid on
hold off