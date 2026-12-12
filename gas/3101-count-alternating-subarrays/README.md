# 3101. Count Alternating Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/count-alternating-subarrays/)

## 思路

交替子数组要求相邻元素两两不同。维护当前连续交替段的长度 `len`，以当前位置结尾的合法子数组有 `len` 个，累加即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

