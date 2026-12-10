# 1918. Kth Smallest Subarray Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/kth-smallest-subarray-sum/)

## 思路

二分答案，用滑动窗口统计和不超过 mid 的子数组个数，与 k 比较收缩边界。

## GAS 要点

- 下界取最小元素、上界取总和；计数用 64 位，窗口和单调维护。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log S)
- 空间：O(1)
