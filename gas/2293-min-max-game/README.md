# 2293. Min Max Game（GAS 版）

[LeetCode](https://leetcode.com/problems/min-max-game/)

## 思路

直接原地模拟。每一轮把数组长度减半：新数组中偶数下标取相邻两数的较小值，奇数下标取较大值。重复直到只剩一个元素。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

