# 1545. Find Kth Bit in Nth Binary String（GAS 版）

[LeetCode](https://leetcode.com/problems/find-kth-bit-in-nth-binary-string/)

## 思路

利用 S(n) 的递归结构，把 k 不断映射到左半部分或翻转后的右半部分，同时跟踪是否反转。

## GAS 要点

- 中点是 2^(n-1)，长度是 2^n-1；右半部分映射为 len-k+1 并翻转反转标记。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
