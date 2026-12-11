# 2599. Make the Prefix Sum Non-negative（GAS 版）

[LeetCode](https://leetcode.com/problems/make-the-prefix-sum-non-negative/)

## 思路

维护当前前缀和，并把已经遇到的负数放入最小堆。若前缀和变成负数，就把堆中最小的
负数移到数组末尾：这相当于从当前前缀和中删去它，同时操作次数加一。贪心地移走最小
的负数可以让前缀和恢复得最多。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

