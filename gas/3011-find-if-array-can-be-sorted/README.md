# 3011. Find if Array Can Be Sorted（GAS 版）

[LeetCode](https://leetcode.com/problems/find-if-array-can-be-sorted/)

## 思路

只有二进制中 `1` 的个数相同的元素才能交换。把数组按连续且 popcount 相同的元素分组，每组内部可以排成有序；只要前一组的最大值不超过后一组的最小值，整个数组就能排好序。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)

