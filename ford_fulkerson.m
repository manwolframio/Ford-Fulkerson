function [flow, maxFlow, S_reachable, C_residual] = ford_fulkerson(C, s, t)
% Implementación de Ford–Fulkerson con BFS (Edmonds–Karp)
% Input:
% - C: Matriz de adyacencia del grafo
% - s: Nodo origen
% - t: Nodo sumider
% Output: 
% - flow: es la matriz (nxn) de flujo final, donde flow(u,v) indica cuánto
% circula por la arista (u -> v) y es 0 si no existe o no se usa.
% - maxFlow: es el valor del flujo máximo (|f|) entre (s) y (t), es decir
% la suma neta que sale de (s) y llega a (t).
% - S_reachable: es el conjunto de vértices alcanzables desde (s) en la red
% residual final, define el lado (S) del corte mínimo.
% - C_residual: es la matriz de capacidades residuales al terminar,
% en ella no queda ningún camino de (s) a (t) y las aristas de (S) a (\S) 
% están saturadas.

n = size(C,1); %  Numero de nodos
flow = zeros(n); % Flujo inicial
C_residual = C; % Red residual 
maxFlow = 0; % Flujo máximo final
while true
    [path, deltaPath] = bfs_aum(C_residual, s, t); % Buscamos un camino al sumidero, devuelve el minimo de las capacidades
    if isempty(path) % si no hay ya está 
        break;
    end
    maxFlow = maxFlow + deltaPath;
    for i = 1:numel(path)-1
        u = path(i);
        v = path(i+1);
        % Para cada par ordenados de nodos del path entre s y t
        if C(u,v) > 0 % Si su capacidad es positiva le sumamos deltaPath
            flow(u,v) = flow(u,v) + deltaPath;
        else % Si es negativa o cero se lo restamos
            flow(v,u) = flow(v,u) - deltaPath;
        end
        % Ajustamos ahora la red residual a la inversa
        C_residual(u,v) = C_residual(u,v) - deltaPath;
        C_residual(v,u) = C_residual(v,u) + deltaPath;
    end
end
S_reachable = alcance_res(C_residual, s);
end

function [path, bottleneck] = bfs_aum(Cr, s, t)
% BFS en la residual con cola basada en índices
n = size(Cr,1);
prev = -ones(n,1);
capOnPath = zeros(n,1);
queue = zeros(1, n);
head = 1;
tail = 1;
queue(tail) = s;
tail = tail + 1;
prev(s) = 0;
capOnPath(s) = inf;
while head < tail
    u = queue(head);
    head = head + 1;
    for v = 1:n
        if prev(v) == -1 && Cr(u,v) > 0
            prev(v) = u;
            capOnPath(v) = min(capOnPath(u), Cr(u,v));
            if v == t
                break;
            end
            queue(tail) = v;
            tail = tail + 1;
        end
    end
    if prev(t) ~= -1
        break;
    end
end
if prev(t) == -1
    path = [];
    bottleneck = 0;
    return;
end
path = t;
while path(1) ~= s
    path = [prev(path(1)); path];
end
bottleneck = capOnPath(t);

end

function S = alcance_res(Cr, s)
% Conjunto de vértices alcanzables desde s con aristas residuales positivas
n = size(Cr,1);
vis = false(n,1);
queue = zeros(1, n);
head = 1;
tail = 1;
queue(tail) = s;
tail = tail + 1;
vis(s) = true;
while head < tail
    u = queue(head);
    head = head + 1;
    for v = 1:n
        if ~vis(v) && Cr(u,v) > 0
            vis(v) = true;
            queue(tail) = v;
            tail = tail + 1;
        end
    end
end
S = find(vis).';
end

