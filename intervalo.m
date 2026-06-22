t = 0:0.01:3;

% definir la funcion de velocidad

v = 4*t - 2;

% desplazamiento
desplazamiento = trapz(t,v);

% velocidad absoluta
v_abs = abs(4*t - 2);

% distacia total
distancia_total = trapz(t,v_abs);

% mostrar resultados
disp(['Desplazamiento:', num2str(desplazamiento),'metros']);
disp(['Distancia Total Recorrida:',num2str(distancia_total),'Metros']);
