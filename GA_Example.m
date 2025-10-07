% -------------------------------------------------------------------------
% ÉXITO DEL ALGORITMO GENÉTICO EN RASTRIGIN (v3 - CORRECCIÓN DEFINITIVA)
% Finalidad: Mostrar cómo el AG explora el espacio y encuentra el óptimo
% global donde los métodos clásicos fallan.
% Author: Aboud BARSEKH-ONJI (D.Sc.)
% Universidad Anáhuac México Sur - Faculty of Engineering
% Email: aboud.barsekh@anahuac.mx
% ORCID: 0009-0004-5440-8092
% -------------------------------------------------------------------------

% --- PASO 1: Definir la Función Objetivo ---
rastrigin = @(x) 20 + (x(1)^2 - 10*cos(2*pi*x(1))) + (x(2)^2 - 10*cos(2*pi*x(2)));

% --- PASO 2: Preparar la Función para Guardar el Historial ---

global history;
history = []; % Se inicializa la variable que guardará los datos

% **AQUÍ ESTÁ LA CORRECCIÓN PRINCIPAL**
% La función ahora devuelve los 3 argumentos que el solver espera internamente.
function [state, options, changed] = saveBestPoint(options, state, flag)
    global history;
    % No queremos modificar el estado, solo guardar datos, por lo que
    % establecemos 'changed' en false.
    changed = false;

    if strcmp(flag, 'iter')
        % Encontrar el índice del mejor individuo de la generación actual
        [~, bestIdx] = min(state.Score);
        % Obtener sus coordenadas
        bestSolution = state.Population(bestIdx,:);
        % Añadirlo a nuestro historial
        history = [history; bestSolution];
    end
end

% Opciones del algoritmo genético
opts = optimoptions('ga', 'PopulationSize', 100, ...
                          'MaxGenerations', 50, ...
                          'PlotFcn', @gaplotbestf, ...
                          'OutputFcn', @saveBestPoint); % Se pasa el manejador directamente

% --- PASO 3: Ejecutar el Algoritmo ---
fprintf('--- Ejecutando Algoritmo Genético en la Función de Rastrigin ---\n');

nvars = 2;
lb = [-5.12, -5.12];
global history;
history = []; % Reiniciar el historial antes de cada ejecución
[solucion_ga, valor_minimo] = ga(rastrigin, nvars, [], [], [], [], lb, ub, [], opts);
history = []; % Reiniciar el historial antes de cada ejecución
[solucion_ga, valor_minimo] = ga(rastrigin, nvars, [], [], [], [], lb, ub, [], opts);

fprintf('\n--- Resultados del Algoritmo Genético ---\n');
fprintf('El óptimo global real está en (0.0, 0.0) con valor 0.\n');
fprintf('Solución encontrada: (%.4f, %.4f)\n', solucion_ga(1), solucion_ga(2));
fprintf('Valor de la función en ese punto: %.4f\n', valor_minimo);


% --- PASO 4: Visualizar el Éxito y la Ruta de Exploración ---

[X1, X2] = meshgrid(-5.12:0.1:5.12, -5.12:0.1:5.12);
Z_data = [X1(:), X2(:)];
Z = zeros(size(Z_data,1),1);
for i=1:size(Z_data,1)
    Z(i) = rastrigin(Z_data(i,:));
end
Z = reshape(Z, size(X1));

figure;
contour(X1, X2, Z, 50);
hold on;
colorbar;
axis equal;

plot(history(:,1), history(:,2), 'r-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'r', 'DisplayName', 'Ruta del Mejor Individuo');
plot(history(1,1), history(1,2), 'kx', 'MarkerSize', 15, 'LineWidth', 3, 'DisplayName', 'Mejor de 1ra Gen.');
plot(solucion_ga(1), solucion_ga(2), 'gs', 'MarkerSize', 15, 'MarkerFaceColor', 'g', 'DisplayName', 'Solución Final');
plot(0, 0, 'ms', 'MarkerSize', 15, 'MarkerFaceColor', 'm', 'DisplayName', 'Óptimo Global');

title('Ruta de Exploración del Algoritmo Genético');
xlabel('Parámetro x1');
ylabel('Parámetro x2');
legend('show', 'Location', 'northeast');
hold off;

% --- PASO 5: Guardar la Imagen ---
output_folder = 'imagenes_optimizacion';
if ~exist(output_folder, 'dir')
   mkdir(output_folder);
end
file_name = fullfile(output_folder, 'rastrigin_exito_ga.png');
saveas(gcf, file_name);

fprintf('\nLa gráfica del éxito del AG ha sido guardada en la carpeta: %s\n', output_folder);