# 3005. Count Elements With Maximum Frequency（GAS 版）

[LeetCode](https://leetcode.com/problems/count-elements-with-maximum-frequency/)

## 思路

先统计每个数值的出现次数，并记录最大频次；再遍历计数数组，把所有等于最大频次的次数累加。答案就是出现次数最多的那些元素的个数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 100)
- 空间：O(100)

