# 1534. Count Good Triplets（GAS 版）

[LeetCode](https://leetcode.com/problems/count-good-triplets/)

## 思路

三重循环枚举所有 i 小于 j 小于 k，依次检查三个绝对值条件。

## GAS 要点

- 取绝对值用符号掩码的 xor/sub 技巧，三个条件全部满足才累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^3)
- 空间：O(1)
