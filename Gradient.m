% -------------------------------------------------------------------------
% EJEMPLO DE OPTIMIZACIÓN CON DESCENSO DE GRADIENTE
% Finalidad: Encontrar el mínimo de una función de dos variables de forma
% iterativa.
% Author: Aboud BARSEKH-ONJI (D.Sc.)
% Universidad Anáhuac México Sur - Faculty of Engineering
% Email: aboud.barsekh@anahuac.mx
% ORCID: 0009-0004-5440-8092% -------------------------------------------------------------------------

% --- PASO 1: Definición de la Función Objetivo y su Gradiente ---

% Definimos la función f(x1, x2) usando una función anónima.
% Nuestro objetivo es encontrar el mínimo de esta función.
funcion_objetivo = @(x1, x2) (x1 - 10).^2 + (x2 - 8).^2;

% Definimos la función para el gradiente de f(x1, x2).
% El gradiente es un vector [df/dx1, df/dx2].
gradiente = @(x1, x2) [2*(x1 - 10); 2*(x2 - 8)];

% --- PASO 2: Configuración del Algoritmo de Descenso de Gradiente ---

% Parámetros del algoritmo.
punto_inicial = [0; 0]; % Punto de partida aleatorio (x1=0, x2=0).
tasa_aprendizaje = 0.1; % Tamaño del paso que damos en cada iteración.
num_iteraciones = 30;   % Número de pasos que daremos.

% Historial para guardar el camino que recorre el algoritmo.
camino = zeros(2, num_iteraciones + 1);
camino(:, 1) = punto_inicial;

% Punto actual que se irá actualizando en cada iteración.
punto_actual = punto_inicial;

% --- PASO 3: Ejecución del Algoritmo Iterativo ---

fprintf('--- Ejecutando Descenso de Gradiente ---\n');
for i = 1:num_iteraciones
    % Calcular el gradiente en el punto actual.
    grad = gradiente(punto_actual(1), punto_actual(2));
    
    % Actualizar el punto moviéndonos en la dirección OPUESTA al gradiente.
    punto_actual = punto_actual - tasa_aprendizaje * grad;
    
    % Guardar el nuevo punto en nuestro historial.
    camino(:, i+1) = punto_actual;
    
    % Opcional: Mostrar el progreso.
    % fprintf('Iteración %d: Posición (%.2f, %.2f)\n', i, punto_actual(1), punto_actual(2));
end

solucion_optima = punto_actual;
valor_minimo = funcion_objetivo(solucion_optima(1), solucion_optima(2));

fprintf('\n--- Resultados de la Optimización ---\n');
fprintf('Coordenada x1 óptima: %.4f\n', solucion_optima(1));
fprintf('Coordenada x2 óptima: %.4f\n', solucion_optima(2));
fprintf('Valor mínimo de la función: %.4f\n', valor_minimo);

% --- PASO 4: Visualización Gráfica ---

% Crear una malla de puntos para graficar la función.
[X1, X2] = meshgrid(0:0.5:20, 0:0.5:20);
Z = funcion_objetivo(X1, X2);

% Crear la figura y el mapa de contorno.
figure;
% Dibuja las líneas de contorno de la función objetivo.
contour(X1, X2, Z, 20); 
hold on;
colorbar; % Muestra una barra de colores para los niveles de altura.
axis equal;

% Dibujar el camino seguido por el algoritmo.
plot(camino(1, :), camino(2, :), 'r-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'r');

% Marcar el punto inicial y final.
plot(punto_inicial(1), punto_inicial(2), 'bo', 'MarkerSize', 10, 'MarkerFaceColor', 'b', 'DisplayName', 'Inicio');
plot(solucion_optima(1), solucion_optima(2), 'go', 'MarkerSize', 10, 'MarkerFaceColor', 'g', 'DisplayName', 'Mínimo Encontrado');

% Configuraciones de la gráfica.
title('Camino del Descenso de Gradiente');
xlabel('Variable x1');
ylabel('Variable x2');
legend('show', 'Location', 'northwest');
grid on;
hold off;

% --- PASO 5: Guardar la Imagen ---

output_folder = 'imagenes_optimizacion';
if ~exist(output_folder, 'dir')
   mkdir(output_folder);
end

file_name = fullfile(output_folder, 'optimizacion_gradiente_resultado.png');
saveas(gcf, file_name);

fprintf('\nLa gráfica ha sido guardada en la carpeta: %s\n', output_folder);