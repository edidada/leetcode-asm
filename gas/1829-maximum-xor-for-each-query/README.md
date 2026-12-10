# 1829. Maximum XOR for Each Query（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-xor-for-each-query/)

## 思路

先求全部元素的异或和，每次答案取 total 异或全 1 掩码，再把末尾元素从 total 中移除。

## GAS 要点

- 掩码为 2^maximumBit 减一；返回长度为 numsSize 的数组。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
