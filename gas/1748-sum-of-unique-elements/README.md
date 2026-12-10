# 1748. Sum of Unique Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-unique-elements/)

## 思路

元素范围 1..100，用计数数组统计出现次数，最后累加只出现一次的元素。

## GAS 要点

- 计数表 101 项；求和时按下标即元素值直接累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)
