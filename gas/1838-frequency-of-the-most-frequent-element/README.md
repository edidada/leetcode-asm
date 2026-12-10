# 1838. Frequency of the Most Frequent Element（GAS 版）

[LeetCode](https://leetcode.com/problems/frequency-of-the-most-frequent-element/)

## 思路

排序后滑动窗口，窗口内都提升到右端值的成本为右端值乘长度减窗口和，超过 k 就收缩左端。

## GAS 要点

- 成本与窗口和都用 64 位；窗口长度实时更新最大值。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
