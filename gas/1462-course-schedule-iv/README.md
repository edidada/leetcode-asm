# 1462. Course Schedule IV（GAS 版）

[LeetCode](https://leetcode.com/problems/course-schedule-iv/)

## 思路

把"课程 u 是课程 v 的先修课"看成有向图可达性，求传递闭包。

课程数不超过 100，因此每门课用 2 个 64 位字（bitset）表示可达集合。先按先修关系置位，再用 bitset 版 Floyd：

```
for k in 0..n-1:
  for i in 0..n-1:
    if reach[i] 含 k: reach[i] |= reach[k]
```

每个查询 `(u, v)` 只查 `reach[u]` 的第 `v` 位。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n² / 64)

参数说明：`queries` 在 `r8`，`queriesSize` 在 `r9`，`queriesColSize` 在 `[rbp+16]`，`returnSize` 在 `[rbp+24]`。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
