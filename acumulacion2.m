% Rango de tiempo
t = 0:0.1:300;

% Velocidad de los vehículos A y B
v_A = 3*t;
v_B = 3*t + 4;

% Desplazamiento utilizando integración numérica
s_A = cumtrapz(t,v_A);
s_B = cumtrapz(t,v_B);

% Graficar Velocidad vs. Tiempo
figure;
subplot(2,1,1);
plot(t,v_A,'b-',t,v_B,'r--');
legend('Velocidad A','Velocidad B');
title('Velocidad vs. Tiempo');
xlabel('Tiempo (s)');
ylabel('Velocidad (m/s)');

% Graficar Desplazamiento vs. Tiempo
subplot(2,1,2);
plot(t,s_A,'b-',t,s_B,'r--');
legend('Desplazamiento A','Desplazamiento B');
title('Desplazamiento vs. Tiempo');
xlabel('Tiempo (s)');
ylabel('Desplazamiento (m)');