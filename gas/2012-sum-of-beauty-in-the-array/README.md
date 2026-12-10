# 2012. Sum of Beauty in the Array（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-beauty-in-the-array/)

## 思路

预处理前缀最大值与后缀最小值，再按题面规则累加每个位置的 beauty。

## GAS 要点

- beauty 2 需同时大于左侧全部并小于右侧全部，beauty 1 只看相邻两个元素。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
