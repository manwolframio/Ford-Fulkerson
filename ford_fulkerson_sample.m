%% Codigo de ejemplo del uso del algoritmo de ford-fulkerson
% 
% Demostración de Ford–Fulkerson en un grafo dirigido aleatorio
clear;
clc;
close all;

% Parámetros del grafo
n = 10;
p = 0.18;
capMin = 1;
capMax = 9;
s = 1;
t = n;

% Generar grafo y matriz de capacidades C (n x n)
[C, G] = generar_grafo_dirigido(n, p, [capMin capMax]);

% Ejecutar Ford–Fulkerson
[flow, maxFlow, S_reachable, C_residual] = ford_fulkerson(C, s, t);

% Mostrar resultados numéricos
fprintf('Valor de flujo máximo |f| = %d\n', maxFlow);
fprintf('Tamaño del corte mínimo cap(S, Sbar) = %d\n', capacidad_corte(C, S_reachable));
fprintf('Cardinal de S en el corte mínimo: %d\n', numel(S_reachable));

% Dibujar grafo con capacidades y flujo
figure('Color','w');
h = plot(G,'ArrowSize', 10);
title(sprintf('Grafo dirigido con capacidades y flujo máximo |f|=%d', maxFlow));

% Etiquetas de aristas: capacidad y flujo usado
L = cell(numedges(G),1);
E = G.Edges.EndNodes;
for k = 1:numedges(G)
    u = E(k,1); v = E(k,2);
    cap = C(u,v);
    fuv = flow(u,v);
    if fuv > 0
        L{k} = sprintf('%d/%d', fuv, cap);
    else
        L{k} = sprintf('0/%d', cap);
    end
end
labeledge(h, 1:numedges(G), L);

% Resaltar aristas con flujo positivo
usar = find(arrayfun(@(k) flow(E(k,1),E(k,2))>0, 1:numedges(G)));
highlight(h, 'Edges', usar, 'LineWidth', 2.5);

% Resaltar lados del corte mínimo S y Sbar
V = 1:n;
Sbar = setdiff(V, S_reachable);
highlight(h, S_reachable, 'NodeColor', 'red');
highlight(h, Sbar, 'NodeColor', 'green');

% Mostrar matrices en consola
disp('Matriz de flujo f(u,v):'); disp(flow);
disp('Matriz residual C_f(u,v):'); disp(C_residual);

function cap = capacidad_corte(C, S)
% Capacidad del corte (S, Sbar) en grafo dirigido con matriz C
n = size(C,1);
V = 1:n;
Sbar = setdiff(V, S);
cap = sum(sum(C(S, Sbar)));
end

function [C, G] = generar_grafo_dirigido(n, p, capRange)
% Genera un grafo dirigido aleatorio con capacidades enteras
C = zeros(n);
for u = 1:n
    for v = 1:n
        if u ~= v && rand < p
            C(u,v) = randi(capRange, 1);
        end
    end
end
[U,V,cap] = find(C);
G = digraph(U, V, cap, n);
end
