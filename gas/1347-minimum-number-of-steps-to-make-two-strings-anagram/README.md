# 1347. Minimum Number of Steps to Make Two Strings Anagram（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-steps-to-make-two-strings-anagram/)

## 思路

统计每个字母在两串中的出现次数之差，s 中多出的字符数量就是答案。

## GAS 要点

- 同一循环里对 s 加一、对 t 减一，最后只累加正值。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
