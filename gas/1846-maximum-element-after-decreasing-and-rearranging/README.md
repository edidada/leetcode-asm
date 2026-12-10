# 1846. Maximum Element After Decreasing and Rearranging（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-element-after-decreasing-and-rearranging/)

## 思路

排序后首元素置 1，后续元素取自身与前一个加一的较小值。

## GAS 要点

- 排序用堆排序；单趟扫描即可得到最终最大元素。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
