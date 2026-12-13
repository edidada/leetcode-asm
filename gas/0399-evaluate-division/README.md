# 399. Evaluate Division

变量名去重成节点（≤ 80 个），构造比值邻接矩阵 `adj399`：`a→b` 填 `values[k]`，`b→a` 填其倒数，对角线置 1.0。

随后 Floyd 求连通传递：若 `adj[i][k]` 与 `adj[k][j]` 均非 0 而 `adj[i][j]` 为 0，则令 `adj[i][j] = adj[i][k] * adj[k][j]`。

查询时两边都查得到下标且 `adj[a][b] != 0` 就返回乘积，否则返回 -1.0。