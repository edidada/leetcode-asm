# 633. Sum of Square Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-square-numbers/)

## 思路

双指针：a 从 0、b 从 floor(sqrt(c)) 出发，平方和偏小加 a、偏大减 b。

## GAS 要点

- 平方在 64 位下 imulq，避免溢出。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(sqrt(c))
- 空间：O(1)
