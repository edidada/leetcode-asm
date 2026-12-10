# 1952. Three Divisors（GAS 版）

[LeetCode](https://leetcode.com/problems/three-divisors/)

## 思路

枚举到 sqrt(n) 的因子并统计因子总数，判断是否恰好为 3。

## GAS 要点

- 完全平方时中间因子只计一次；其余因子成对计两次。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(sqrt(n))
- 空间：O(1)
