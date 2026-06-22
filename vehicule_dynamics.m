function dxdt = vehicule_dynamics(t,x,m,c,k)
    % x(1) es la posicion, x(2) es la velocidad
    dxdt = zeros(2,1);
    dxdt(1) = x(2);

    % Simular un vehiculo lider que cambia su velocidad
    leader_speed = 20 + 5*sin(0.5*t);
    dxdt(2) = (-c*x(2) - k*(x(1) - leader_speed)) / m;
end
