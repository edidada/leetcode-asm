# 232. Implement Queue using Stacks

用两个栈：`in` 负责入队，`out` 负责出队。

- `push(x)`：直接压 `in`；
- `pop` / `peek`：若 `out` 为空，就把 `in` 里的元素**全部倒入** `out`（顺序天然反转，`out` 栈顶即队首），然后从 `out` 取；`pop` 额外把 `out` 深度减一；
- `empty()`：`ni == 0 && no == 0`。

每个元素最多被搬一次，均摊 `O(1)`。结构体字段：`in`（0）、`out`（8）、`ni`（16）、`no`（20），`create` 时 `malloc` 结构体与两个 10005 长度的数组。
