# 768. Max Chunks To Make Sorted II（GAS 版）

[LeetCode](https://leetcode.com/problems/max-chunks-to-make-sorted-ii/)

## 思路

预处理前缀最大值 `pmax` 和后缀最小值 `smin`（数组内可能有重复值，不能靠"排序后比对下标"）。若 `pmax[i] <= smin[i+1]`，说明 `i` 左侧不会混入右侧更小的元素，可以在此切分，答案加一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

