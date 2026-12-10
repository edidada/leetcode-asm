# 1863. Sum of All Subset XOR Totals（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-all-subset-xor-totals/)

## 思路

所有子集异或值之和等于所有元素的按位或再乘以 2 的 n-1 次方。

## GAS 要点

- 先求按位或，再用 cl 位移一次完成乘方。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
