# 282. Expression Add Operators

DFS 枚举第一个数之后每个切分点插入 `+`、`-`、`*`。

状态携带 `val`（当前表达式值）与 `prev`（最近一个参与乘法的项）：

- `+n`：`val+n`，`prev=+n`
- `-n`：`val-n`，`prev=-n`
- `*n`：`val-prev+prev*n`，`prev=prev*n`

多位数不能有前导零（单个数 `0` 除外）；值用 64 位累加，避免中间乘积溢出。