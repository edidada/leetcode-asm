# 3107. Minimum Operations to Make Median of Array Equal to K（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-median-of-array-equal-to-k/)

## 思路

升序排序后中位数是 nums[n/2]。只能加减 1，代价就是绝对差之和：

- 中位数大于 k：把左半部分（含中位数）里大于 k 的都降到 k；
- 中位数小于 k：把右半部分（含中位数）里小于 k 的都升到 k；
- 相等就是 0。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

