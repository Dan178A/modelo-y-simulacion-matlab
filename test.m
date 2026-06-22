% Datos: hora del dia y trafico vehicular
horas_dia = [6 7 8 9 10 11 12];
trafico = [100 150 200 250 300 350 400];

% modelo de regresion lineal
coeficientes = polyfit(horas_dia,trafico,1);

% predicciones
horas_prediccion = linspace(6,12,100);
trafico_predicho = polyval(coeficientes,horas_prediccion);

% Graficar
figure;
plot(horas_dia,trafico,'o',"MarkerSize",10);
hold on;
plot(horas_prediccion,trafico_predicho,'-r', 'LineWidth' ,2); % X Graficar a linea de regresiön
xlabel('hora del dia');
ylabel( ' Tråfico vehicular');
title( 'Regresiön lineal de tråfico vehicular ');
legend( 'Datos ' ,'Linea de regresion' ,' Location', 'northwest');
grid On;

% X Interpretaciön de resultados
disp( 'Coeficientes del nodelo de regresiön lineal: ');
disp(['Pendiente (coeficiente 1):',num2str(coeficientes(1))]);
disp(['Término independiente (coeficiente 2):', num2str(coeficientes(2))])