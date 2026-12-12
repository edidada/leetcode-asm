# 3669. Balanced K-Factor Decomposition（GAS 版）

[LeetCode](https://leetcode.com/problems/balanced-k-factor-decomposition/)

## 思路

把 n 拆成恰好 k 个正整数乘积，等价于在 n 的约数里按非递减顺序取 k 个连乘等于 n。约数个数很少（<=128），直接 DFS 枚举，记录 (最大因子 - 最小因子) 最小的那组，搜索时按非递减取约数即可去重。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(d^k)（d 为约数个数）
- 空间：O(k)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
