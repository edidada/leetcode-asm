# 2048. Next Greater Numerically Balanced Number（GAS 版）

[LeetCode](https://leetcode.com/problems/next-greater-numerically-balanced-number/)

## 思路

从 n+1 开始暴力检查：每个出现的数字 d 必须恰好出现 d 次。

## GAS 要点

- 数字计数表 10 项，逐位除十统计；校验时为零的位直接跳过。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(答案 * 位数)
- 空间：O(1)
