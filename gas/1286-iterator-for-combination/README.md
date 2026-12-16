# 1286. Iterator for Combination

结构体 `{ char *chars; int *idx; int n; int k; int alive; }`（偏移 0 / 8 / 16 / 20 / 24）。

- 创建时 `idx = [0, 1, ..., k-1]`，`alive = (k <= n)`；
- `next`：按 `idx` 取字符 `malloc(k+1)` 拼出当前组合，然后把 `idx` 推进到下一个字典序组合——从右往左找第一个还能加一的位置 `idx[i] < n-k+i`，其后依次紧邻；找不到则 `alive = 0`；
- `hasNext` 返回 `alive`。

复杂度：`next` O(k)，`hasNext` O(1)。
