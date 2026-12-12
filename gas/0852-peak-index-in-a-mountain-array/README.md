# 852. Peak Index in a Mountain Array（GAS 版）

[LeetCode](https://leetcode.com/problems/peak-index-in-a-mountain-array/)

## 思路

标准二分：比较 `arr[mid]` 与 `arr[mid+1]`，若上升则峰在右半区，否则在左半区（含 mid），最终 `lo == hi` 即峰下标。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
