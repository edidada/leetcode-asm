# 1743. Restore the Array From Adjacent Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/restore-the-array-from-adjacent-pairs/)

## 思路

每个值最多两个邻居：记录前两个邻居与度数，从度为 1 的端点沿链走完整条路径。

## GAS 要点

- 值域 -100000..100000 统一加 100000 作下标；用哨兵 -2^31 表示无前驱。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)
