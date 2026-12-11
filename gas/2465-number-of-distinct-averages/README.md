# 2465. Number of Distinct Averages（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-distinct-averages/)

## 思路

排序后每次取首尾两个数求和，用两两比较统计不同的和（和唯一决定平均数）。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

