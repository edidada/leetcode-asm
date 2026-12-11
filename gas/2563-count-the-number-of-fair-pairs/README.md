# 2563. Count the Number of Fair Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-number-of-fair-pairs/)

## 思路

先把数组排序（原地堆排序）。对任意阈值 `T`，用双指针可以在 O(n) 内统计满足 `nums[i] + nums[j] <= T` 的数对个数：`lo` 从 0 开始，`hi` 从 n-1 开始，若和不超过 `T`，则 `lo` 与 `lo+1..hi` 全部构成合法数对。

最终答案 = `count(<= upper) - count(<= lower - 1)`。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

