# Algoritmo de Ford-Fulkerson  
En este repositorio se proporciona una impementación del algoritmo de [Ford-Fulkerson](https://www.cs.yale.edu/homes/lans/readings/routing/ford-max_flow-1956.pdf) para Matlab, originalmente en version 2022b.

El algoritmo en si calcula para un digrafo dado el flujo máximo que se puede establecer entre dos de sus nodos `s` y `t` (source y target) en base a considerar el peso o valor de las aristas del mismo como su capacidad.

Lo que propone el algoritmo es dividir la red en cortes (S y \S) tal que siendo G = (V,E) y los conjuntos S y \S cumplan que S unión \S = V y S insterseccion \S sea el conjunto vacío y cada uno contenga a uno de los dos nodos involucrados, el flujo máximo entre dichos nodos es equivalente al minimo de la capacidad de dichos cortes.

- Autor: Miguel Nicolás Manso Nuñez.
- Email: miguel.manso@uah.es

## Implementación:
En el repositorio se proveen dos scripts.

- **ford_fulkerson.m**: Que es la función de interés. 
- **ford_fulkerson_sample.m**: Que es un testbench para probar la función.

#### `ford_fulkerson.m`

Obtiene el flujo máximo con BFS en la red residual (Edmonds–Karp)

- Sintaxis:
```
[flow, maxFlow, S_reachable, C_residual] = ford_fulkerson(C, s, t)
```
Implementa el algoritmo de Ford–Fulkerson usando BFS para encontrar caminos aumentantes en la red residual, equivalente al método de Edmonds–Karp.
 Al finalizar no queda ningún camino de s a t en la red
residual y el flujo obtenido es máximo. El conjunto S_reachable define el lado S de un corte mínimo (S, V\S).

- Entrada:
    - `C`: Matriz de capacidades n×n del grafo dirigido. C(u,v) ≥ 0 es la capacidad de la arista u-->v. Zeros implican ausencia de arista. Se asume que C es cuadrada y no negativa.
    - `s`: Índice del nodo origen en {1,...,n}.
    . `t`: Indice del nodo sumidero en {1,...,n}, t != s.
- Salida:
    - `flow`: Matriz n×n con el flujo final. flow(u,v) indica cuánto circula por la arista u->v. Es 0 si no existe o no se usa.
    -  `maxFlow`: Valor del flujo máximo |f| entre s y t.
    - `S_reachable`: Vector fila con los vértices alcanzables desde s en la red residual final. Define el lado S del corte mínimo.
    - `C_residual`  Matriz n×n de capacidades residuales al terminar.

- Notas de implementación
    - Búsqueda de caminos aumentantes mediante BFS sobre la residual garantiza O(VE^2) en el peor caso para Edmonds–Karp.
    - C_residual se inicializa con C y se actualiza tras cada aumento.
    - En cada aumento se resta el cuello de botella en aristas directas y se suma en aristas inversas, manteniendo la invariante de factibilidad.
- Complejidad
Cada BFS cuesta O(E). El número de aumentos está acotado por O(VE), por lo que el coste total es O(VE^2).


#### `ford_fulkerson_sample.m`

Demostración del cálculo de flujo máximo entre un origen s y un sumidero t sobre un grafo dirigido aleatorio con capacidades enteras. 

El script:
1) Genera un grafo aleatorio con probabilidad p de arista dirigida.
2) Ejecuta ford_fulkerson(C, s, t) para obtener el flujo máximo.
3) Muestra métricas básicas y visualiza el grafo con etiquetas f/cap.
4) Resalta aristas con flujo positivo y el corte mínimo (S, Sbar).

Requisitos:
- MATLAB R2018b o posterior

Parámetros controlables: 
- `n`: Número de nodos del grafo.
- `p`: Probabilidad de existencia de arista dirigida u→v para u≠v.
- `capMin`: Capacidad mínima entera por arista.
- `capMax`: Capacidad máxima entera por arista.
- `s`: Índice del nodo origen.
- `t`: Índice del nodo sumidero.

Ejecución:

Simplemente ejecuta este script con ford_fulkerson.m en el path.
