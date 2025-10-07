% -------------------------------------------------------------------------
% PROBLEMA DE INGENIERÍA INDUSTRIAL: EOQ CON DESCUENTOS POR CANTIDAD
% Finalidad: Mostrar cómo un análisis local falla en encontrar el costo
% mínimo global en un problema de inventario realista.
% Author: Aboud BARSEKH-ONJI (D.Sc.)
% Universidad Anáhuac México Sur - Faculty of Engineering
% Email: aboud.barsekh@anahuac.mx
% ORCID: 0009-0004-5440-8092
% -------------------------------------------------------------------------

% --- PASO 1: Definir los Parámetros del Problema ---

D = 2000;      % Demanda anual (unidades)
S = 100;       % Costo por ordenar o preparar un pedido ($)
i = 0.20;      % Tasa de costo de mantener inventario (20% del valor del producto)

% Definición de los descuentos por cantidad (las "reglas del juego")
% [Límite inferior de cantidad, Precio por unidad]
precios = [   0, 50;  % De 0 a 499 unidades, el costo es $50
            500, 48;  % De 500 a 999 unidades, el costo es $48
           1000, 46]; % De 1000 unidades en adelante, el costo es $46

% --- PASO 2: Crear la Función de Costo Total (Piecewise) ---

% Vector de cantidades a evaluar (eje X)
Q = 1:1:1500;
CostoTotal = zeros(size(Q));

for k = 1:length(Q)
    q_actual = Q(k);
    
    % Determinar el precio C basado en la cantidad q_actual
    if q_actual >= precios(1,1) && q_actual < precios(2,1)
        C = precios(1,2);
    elseif q_actual >= precios(2,1) && q_actual < precios(3,1)
        C = precios(2,2);
    else
        C = precios(3,2);
    end
    
    % Fórmula del Costo Total Anual
    CostoTotal(k) = (D/q_actual)*S + (q_actual/2)*i*C + D*C;
end

% --- PASO 3: Visualización del "Paisaje" de Costos ---
figure;
plot(Q, CostoTotal, 'b-', 'LineWidth', 2);
title('Función de Costo Total para EOQ con Descuentos');
xlabel('Cantidad de Pedido (Q)');
ylabel('Costo Anual Total ($)');
grid on;
hold on;

% --- PASO 4: Simular el Fracaso del Método Clásico Miope ---

% El enfoque clásico calcula el EOQ para el precio más alto (sin descuento)
C1 = precios(1,2);
H1 = i * C1;
Q_local = sqrt((2*D*S)/H1); % EOQ para el primer tramo de precios

% Calcular el costo en ese punto "localmente óptimo"
Costo_local = (D/Q_local)*S + (Q_local/2)*H1 + D*C1;

fprintf('--- ANÁLISIS MIOPE (CLÁSICO) ---\n');
fprintf('Calculando el EOQ para el precio más alto ($%d)...\n', C1);
fprintf('Mínimo local encontrado en Q = %.0f con un costo de $%.2f\n', Q_local, Costo_local);

% Marcar este punto en la gráfica como la trampa del mínimo local
plot(Q_local, Costo_local, 'ro', 'MarkerSize', 12, 'MarkerFaceColor', 'r', 'DisplayName', 'Mínimo Local (Solución Miope)');

% --- PASO 5: Encontrar la Verdadera Solución Global ---

% Para encontrar el óptimo global, debemos comparar el costo en los mínimos
% de cada curva y en los puntos de ruptura de precios.
[costo_global, idx_global] = min(CostoTotal);
Q_global = Q(idx_global);

fprintf('\n--- ANÁLISIS GLOBAL (CORRECTO) ---\n');
fprintf('El verdadero costo mínimo se encuentra en Q = %.0f con un costo de $%.2f\n', Q_global, costo_global);

% Marcar la solución real en la gráfica
plot(Q_global, costo_global, 'gs', 'MarkerSize', 12, 'MarkerFaceColor', 'g', 'DisplayName', 'Mínimo Global (Solución Real)');
legend('show');
hold off;

% --- PASO 6: Guardar la Imagen ---
output_folder = 'imagenes_optimizacion';
if ~exist(output_folder, 'dir')
   mkdir(output_folder);
end
file_name = fullfile(output_folder, 'eoq_falla_clasica.png');
saveas(gcf, file_name);
fprintf('\nLa gráfica ha sido guardada en la carpeta: %s\n', output_folder);