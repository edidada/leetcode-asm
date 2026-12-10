# 1380. Lucky Numbers in a Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/lucky-numbers-in-a-matrix/)

## 思路

先求每行最小值与每列最大值，再收集同时等于两者元素的值。

## GAS 要点

- 行最小值初值取 0x7fffffff，列最大值初值取 -1，一趟扫描同时更新。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(m+n)
