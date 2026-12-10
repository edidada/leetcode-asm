# 1295. Find Numbers with Even Number of Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/find-numbers-with-even-number-of-digits/)

## 思路

对每个数不断除以 10 统计位数，位数为偶数则答案加一。

## GAS 要点

- testl $1 判断位数奇偶，避免额外比较指令。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)
