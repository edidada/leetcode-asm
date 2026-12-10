# 1780. Check if Number is a Sum of Powers of Three（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-number-is-a-sum-of-powers-of-three/)

## 思路

三进制每一位只能是 0 或 1，出现数字 2 就无法表示成互不相同的 3 的幂之和。

## GAS 要点

- 反复除以 3 检查余数，余数为 2 立即返回假。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
