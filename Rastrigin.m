% -------------------------------------------------------------------------
% FALLA DE UN MÉTODO CLÁSICO EN UNA FUNCIÓN MULTIMODAL (RASTRIGIN)
% Finalidad: Demostrar cómo el descenso de gradiente queda atrapado en un
% mínimo local, fallando en encontrar el óptimo global.
% Author: Aboud BARSEKH-ONJI (D.Sc.)
% Universidad Anáhuac México Sur - Faculty of Engineering
% Email: aboud.barsekh@anahuac.mx
% ORCID: 0009-0004-5440-8092
% -------------------------------------------------------------------------

% --- PASO 1: Definición de la Función de Rastrigin y su Gradiente ---

% La fórmula para 2 dimensiones es: f(x1,x2) = 20 + (x1^2 - 10*cos(2*pi*x1)) + (x2^2 - 10*cos(2*pi*x2))
rastrigin = @(x1, x2) 20 + (x1.^2 - 10*cos(2*pi*x1)) + (x2.^2 - 10*cos(2*pi*x2));

% El gradiente (derivadas parciales) es:
% df/dx1 = 2*x1 + 20*pi*sin(2*pi*x1)
% df/dx2 = 2*x2 + 20*pi*sin(2*pi*x2)
grad_rastrigin = @(x1, x2) [2*x1 + 20*pi*sin(2*pi*x1); 2*x2 + 20*pi*sin(2*pi*x2)];

% --- PASO 2: Visualización de la Función ---

% Crear una malla de puntos para graficar.
[X1, X2] = meshgrid(-5.12:0.1:5.12, -5.12:0.1:5.12);
Z = rastrigin(X1, X2);

% Gráfica 3D de la superficie.
figure;
surf(X1, X2, Z, 'EdgeColor', 'none');
title('Superficie de la Función de Rastrigin');
xlabel('Parámetro x1');
ylabel('Parámetro x2');
zlabel('Costo f(x1, x2)');
colorbar;
fprintf('Mostrando la gráfica 3D. Cierrela para continuar...\n');

% Guardar la imagen 3D.
output_folder = 'imagenes_optimizacion';
if ~exist(output_folder, 'dir')
   mkdir(output_folder);
end
file_name_3d = fullfile(output_folder, 'rastrigin_3d.png');
saveas(gcf, file_name_3d);


% --- PASO 3: Ejecución del Algoritmo de Descenso de Gradiente ---

% El óptimo global está en (0,0). Elegimos un punto de partida
% que garantice que caerá en una trampa.
punto_inicial = [2.8; 3.1]; 
tasa_aprendizaje = 0.005; % Una tasa pequeña para no saltar entre valles.
num_iteraciones = 100;

% Historial para guardar el camino.
camino = zeros(2, num_iteraciones + 1);
camino(:, 1) = punto_inicial;
punto_actual = punto_inicial;

for i = 1:num_iteraciones
    grad = grad_rastrigin(punto_actual(1), punto_actual(2));
    punto_actual = punto_actual - tasa_aprendizaje * grad;
    camino(:, i+1) = punto_actual;
end

solucion_encontrada = punto_actual;
valor_encontrado = rastrigin(solucion_encontrada(1), solucion_encontrada(2));

fprintf('\n--- Resultados del Método Clásico ---\n');
fprintf('El óptimo global real está en (0.0, 0.0) con valor 0.\n');
fprintf('Solución encontrada: (%.4f, %.4f)\n', solucion_encontrada(1), solucion_encontrada(2));
fprintf('Valor de la función en ese punto: %.4f\n', valor_encontrado);


% --- PASO 4: Visualización del Fracaso en 2D ---

% Gráfica 2D de contorno con el camino.
figure;
contour(X1, X2, Z, 50);
hold on;
colorbar;
axis equal;

% Dibujar el camino del algoritmo.
plot(camino(1, :), camino(2, :), 'r-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'r');

% Marcar puntos clave.
plot(punto_inicial(1), punto_inicial(2), 'kx', 'MarkerSize', 15, 'LineWidth', 3, 'DisplayName', 'Inicio');
plot(solucion_encontrada(1), solucion_encontrada(2), 'go', 'MarkerSize', 10, 'MarkerFaceColor', 'g', 'DisplayName', 'Atrapado en Mínimo Local');
plot(0, 0, 'ms', 'MarkerSize', 15, 'MarkerFaceColor', 'm', 'DisplayName', 'Óptimo Global (No Encontrado)');

title('Fracaso del Descenso de Gradiente en la Función de Rastrigin');
xlabel('Parámetro x1');
ylabel('Parámetro x2');
legend('show', 'Location', 'northeast');
hold off;

% Guardar la imagen 2D.
file_name_2d = fullfile(output_folder, 'rastrigin_falla_gradiente.png');
saveas(gcf, file_name_2d);

fprintf('\nLas gráficas han sido guardadas en la carpeta: %s\n', output_folder);