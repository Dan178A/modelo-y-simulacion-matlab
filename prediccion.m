C = 40000;
Q0 = 100;
tolerancia = 1e-6;
maxIter = 100;
iter = 0;
Q = Q0;

while true
    Qnext = Q - (Q^2 - C) / (2*Q);
    if abs(Qnext - Q) < tolerancia
        break;
    end
    Q = Qnext;
    iter = iter + 1;
    if iter > maxIter
        disp('Se excedio el numero maximo de iteraciones')
        break
    end
end
disp(['la raiz encontrada es:' num2str(Q)]);
disp(['numero de iteraciones:' num2str(iter)]);

f = @(Q) Q.^2 - C;

Q_vals = linspace(0,300,400);
plot(Q_vals,f(Q_vals));
hold on;
plot(Q,f(Q),'ro');
xlabel('flujo de trafico (Q)');
ylabel('f(Q)');
title('Metodo de Newton-Raphson para el calculo del trafico vehicular');
grid on;
