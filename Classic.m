% -------------------------------------------------------------------------
% EJEMPLO DE OPTIMIZACIÓN LINEAL CLÁSICA EN MATLAB (VERSIÓN MEJORADA)
% Finalidad: Maximizar la ganancia y visualizar la función objetivo.
% Author: Aboud BARSEKH-ONJI (D.Sc.)
% Universidad Anáhuac México Sur - Faculty of Engineering
% Email: aboud.barsekh@anahuac.mx
% ORCID: 0009-0004-5440-8092
% -------------------------------------------------------------------------

% --- PASO 1 y 2 se mantienen igual ---
f = [-40; -30]; 
A = [2, 3; 4, 2];
b = [2400; 3200];
lb = [0; 0]; 
[solucion, ganancia_negativa] = linprog(f, A, b, [], [], lb, []);
ganancia_maxima = -ganancia_negativa;
x1_optimo = solucion(1);
x2_optimo = solucion(2);

% Mostrar los resultados en la consola.
fprintf('--- Resultados de la Optimización ---\n');
fprintf('Unidades a producir del Producto A (x1): %.2f\n', x1_optimo);
fprintf('Unidades a producir del Producto B (x2): %.2f\n', x2_optimo);
fprintf('Ganancia Máxima (Z): $%.2f\n', ganancia_maxima);


% --- PASO 3: Visualización Gráfica ---

x1 = 0:1:1200; 
x2_r1 = (2400 - 2*x1) / 3;
x2_r2 = (3200 - 4*x1) / 2;

figure;
hold on; 

% Dibujar las líneas de las restricciones.
plot(x1, x2_r1, 'r', 'LineWidth', 2, 'DisplayName', 'Restricción Mano de Obra');
plot(x1, x2_r2, 'b', 'LineWidth', 2, 'DisplayName', 'Restricción Materia Prima');

% Resaltar la región factible.
x_fill = [0, 800, 600, 0];
y_fill = [0, 0, 400, 800];
fill(x_fill, y_fill, 'g', 'FaceAlpha', 0.2, 'DisplayName', 'Región Factible');

% --------------------------------------------------------------------------
% --- PASO ADICIONAL: Visualización de la Función Objetivo ---
%
% Vamos a dibujar líneas de iso-beneficio para la función Z = 40x1 + 30x2.
% Despejando x2: x2 = (Z - 40*x1) / 30
% Daremos distintos valores a Z para ver cómo se mueve la línea.

% Valores de ganancia (Z) que queremos visualizar.
% Incluimos la ganancia máxima para ver cómo toca la solución.
valores_Z = [15000, 25000, ganancia_maxima]; 

for i = 1:length(valores_Z)
    Z_actual = valores_Z(i);
    x2_objetivo = (Z_actual - 40*x1) / 30;
    
    % Dibujar la línea de iso-beneficio
    plot(x1, x2_objetivo, 'k--', 'LineWidth', 1.5, ...
        'DisplayName', sprintf('Ganancia = $%.0f', Z_actual));
end
% --------------------------------------------------------------------------

% Marcar el punto de la solución óptima (lo dibujamos al final para que quede por encima).
plot(x1_optimo, x2_optimo, 'ko', 'MarkerSize', 12, 'MarkerFaceColor', 'y', 'DisplayName', 'Solución Óptima');

% Configuraciones de la gráfica.
title('Optimización con Función Objetivo Visible');
xlabel('Unidades de Producto A (x1)');
ylabel('Unidades de Producto B (x2)');
legend('show', 'Location', 'northwest');
grid on;
axis([0 1200 0 1200]);
hold off;

% --- PASO 4: Guardar la Imagen ---
output_folder = 'imagenes_optimizacion';
if ~exist(output_folder, 'dir')
   mkdir(output_folder);
end
file_name = fullfile(output_folder, 'optimizacion_clasica_con_objetivo.png');
saveas(gcf, file_name);
fprintf('\nLa gráfica mejorada ha sido guardada en la carpeta: %s\n', output_folder);