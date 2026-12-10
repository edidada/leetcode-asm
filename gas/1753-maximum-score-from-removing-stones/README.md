# 1753. Maximum Score From Removing Stones（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-score-from-removing-stones/)

## 思路

每轮从最大的两堆各取一个石子，直到不足两堆非空，用三次交换维护升序。

## GAS 要点

- 排序后只需检查中间那堆是否为空；每轮得分加一。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(a+b+c)
- 空间：O(1)
