# 1925. Count Square Sum Triples（GAS 版）

[LeetCode](https://leetcode.com/problems/count-square-sum-triples/)

## 思路

先建立平方到根的映射表，再枚举 a、b，若 a^2+b^2 是完全平方数且不超过 n^2 则计数。

## GAS 要点

- 映射表下标即平方值，未命中为 0；内层用 n^2 剪枝。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)
