# 1894. Find the Student that Will Replace the Chalk（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-student-that-will-replace-the-chalk/)

## 思路

先求一轮总消耗，k 对总消耗取模，再从第一个学生开始扣减，第一个不足的学生即答案。

## GAS 要点

- 取模与扣减都用 64 位，避免总消耗超过 32 位。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
