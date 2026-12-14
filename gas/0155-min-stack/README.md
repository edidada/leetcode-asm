# 155. Min Stack

结构体只有三个字段：`vals`（数值栈）、`mins`（到该层为止的最小值栈）、`n`（栈深）。

- `push`：`vals[n] = val`，`mins[n] = min(val, n == 0 ? val : mins[n-1])`，然后 `n++`；
- `pop`：仅 `n--`（数组不回收，栈顶指针就是长度）；
- `top` / `getMin`：直接读 `vals[n-1]` / `mins[n-1]`。

所有操作 `O(1)`。`minStackCreate` 里 `malloc` 结构体与两个 10005 长度的数组，注意结构体内 `vals` 在偏移 0、`mins` 在 8、`n` 在 16。
