# 2220. Minimum Bit Flips to Convert Number（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-bit-flips-to-convert-number/)

## 思路

对 `start` 和 `goal` 做异或，结果中为 1 的位就是两者不同的位，统计这些 1 的个数即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

