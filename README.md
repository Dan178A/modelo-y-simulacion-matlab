# Modelado y Simulación - Proyecto de Licenciatura

Este proyecto contiene un conjunto de scripts y funciones en MATLAB desarrollados como parte de la carrera de licenciatura en Ingeniería. Los programas implementan técnicas de modelado matemático y simulación numérica para resolver problemas de física e ingeniería.

## Contenido del Proyecto

### Sistemas Dinámicos

| Archivo | Descripción |
|---------|-------------|
| `Principal_analogia.m` | Simulación de un sistema masa-resorte-amortiguador. Resuelve las ecuaciones diferenciales del movimiento usando `ode45` y grafica posición y velocidad vs tiempo. |
| `masa_resorte_amortiguador.m` | Modelo de suspensión vehicular. Simula la dinámica de un vehículo follower con masa, amortiguamiento y resorte. |
| `vehicule_dynamics.m` | Define las ecuaciones de dinámica vehicular para el sistema masa-resorte-amortiguador. |

### Teoría de Colas

| Archivo | Descripción |
|---------|-------------|
| `Teoria_colas.m` | Implementa un modelo de colas M/M/1/K para análisis de tráfico vehicular. Calcula probabilidades de estado, número promedio de vehículos y probabilidad de espera. |
| `Teoria_de_cola_multiples.m` | Extiende el modelo de colas para múltiples servidores. |

### Métodos Numéricos

| Archivo | Descripción |
|---------|-------------|
| `Calculo_raices.m` | Implementa el método de Newton-Raphson para encontrar raíces de ecuaciones. |
| `trapecio.m` | Integración numérica usando la regla del trapecio. |
| `Acumulacion.m` | Funciones de acumulación para integración. |
| `acumulacion2.m` | Versión alternativa de acumulación. |
| `intervalo.m` | Cálculo y análisis de intervalos. |

### Probabilidad y Estadística

| Archivo | Descripción |
|---------|-------------|
| `monte_carlo.m` | Simulación de Monte Carlo para modelar el tráfico vehicular. Incluye variación por horas pico y distribución de velocidades. |
| `Ajuste_curvas.m` | Regresión lineal para ajustar datos de tráfico vehicular. Predice el comportamiento del tráfico en función de la hora del día. |
| `prediccion.m` | Modelos de predicción basados en datos históricos. |

### Cinemática

| Archivo | Descripción |
|---------|-------------|
| `velocidad_aceleracion.m` | Cálculo de velocidad y aceleración a partir de datos de posición. |
| `aceleracion_velocidad.m` | Análisis de aceleración y velocidad. |
| `desplazamiento_tiempo.m` | Modelado de desplazamiento en función del tiempo. |
| `velocidad_aceleracion.m` | Relación entre velocidad y aceleración. |

### Otros

| Archivo | Descripción |
|---------|-------------|
| `Principal_analogiav2.m` | Versión alternativa del sistema masa-resorte-amortiguador. |
| `darianny.m` | Funciones auxiliares. |
| `test.m` | Script de pruebas. |
| `unidad2.m` | Contenido de la unidad 2 del curso. |

## Requisitos

- **MATLAB** (versión R2018a o superior recomendada)
- No se requieren toolboxes adicionales para los scripts básicos

## Cómo Ejecutar

1. Abre MATLAB y navega a la carpeta del proyecto
2. Para ejecutar un script específico, simplemente escribe el nombre del archivo en la consola de MATLAB:

```matlab
% Ejemplo: ejecutar el sistema masa-resorte-amortiguador
Principal_analogia

% Ejemplo: ejecutar teoría de colas
Teoria_colas

% Ejemplo: ejecutar ajuste de curvas
Ajuste_curvas
```

## Descripción de los Principales Modelos

### Sistema Masa-Resorte-Amortiguador
Este modelo describe el comportamiento de un sistema de segundo orden con:
- **Masa (m)**: Resistencia a cambiar de estado
- **Amortiguamiento (b)**: Disipación de energía
- **Constante del resorte (k)**: Rigidez del sistema

La ecuación diferencial es:
```
m·x'' + b·x' + k·x = 0
```

### Modelo de Colas M/M/1/K
- **λ (lambda)**: Tasa de llegada de vehículos
- **μ (mu)**: Tasa de servicio
- **K**: Capacidad máxima del sistema

### Simulación de Monte Carlo
Utiliza generación de números aleatorios para estimar resultados probabilísticos. Es útil para modelar incertidumbre en el tráfico vehicular.

## Autor

Proyecto desarrollado como parte de la carrera de Licenciatura en Ingeniería.

## Licencia

Este proyecto es de uso educativo.