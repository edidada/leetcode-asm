# 2229. Check if an Array Is Consecutive（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-an-array-is-consecutive/)

## 思路

把数组复制一份并堆排序，然后检查每个相邻元素是否恰好相差 1。这样同时
保证了最大值减最小值等于 `n-1` 且所有元素互不相同。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)（静态缓冲区）

