# 1442. Count Triplets That Can Form Two Arrays of Equal XOR（GAS 版）

[LeetCode](https://leetcode.com/problems/count-triplets-that-can-form-two-arrays-of-equal-xor/)

## 思路

固定 i 后枚举 k 并累计区间异或，异或为 0 时该区间有 k-i 个合法切分点。

## GAS 要点

- xorl 直接对内存操作数异或并复用其标志位，jnz 判断是否需要累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
