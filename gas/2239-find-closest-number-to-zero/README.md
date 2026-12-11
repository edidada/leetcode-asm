# 2239. Find Closest Number to Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/find-closest-number-to-zero/)

## 思路

遍历数组，维护绝对值最小的数。若出现绝对值更小的数就更新；绝对值相同时取较大的数，从而保证正数优先。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

