# 384. Shuffle an Array

- `solutionCreate`：保存 `orig` 与工作数组 `cur`，并初始化 xorshift32 种子；
- `solutionReset`：把 `orig` 拷回 `cur` 并返回；
- `solutionShuffle`：先把 `cur` 还原成 `orig`，再用 xorshift32 对 `i = n-1..1` 取 `j = rnd % (i+1)` 做 Fisher-Yates 原地交换；
- 结构体 `{ int *orig; int *cur; int n; unsigned state; }`，函数返回内部 `cur` 指针（LeetCode 判题只读）。
复杂度：`reset` `O(n)`，`shuffle` `O(n)`。
