# 1680. Concatenation of Consecutive Binary Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/concatenation-of-consecutive-binary-numbers/)

## 思路

依次把 1..n 的二进制拼接到结果后：左移当前位长再加上当前数字，每步取模。

## GAS 要点

- bsr 求最高有效位下标，加一即得位长；乘法与取模都用 64 位避免溢出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
