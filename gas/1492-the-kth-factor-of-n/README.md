# 1492. The kth Factor of n（GAS 版）

[LeetCode](https://leetcode.com/problems/the-kth-factor-of-n/)

## 思路

从小到大枚举因子，找到第 k 个即返回，否则返回 -1。

## GAS 要点

- divl 后看余数是否为零判断整除；计数命中即与 k 比较。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
