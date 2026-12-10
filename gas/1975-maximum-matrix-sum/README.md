# 1975. Maximum Matrix Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-matrix-sum/)

## 思路

负数个数为偶数时答案取绝对值之和，为奇数时再减去两倍的最小绝对值。

## GAS 要点

- 扫描时同时统计负数个数与最小绝对值；总和用 64 位。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(1)
