# 2670. Find the Distinct Difference Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-distinct-difference-array/)

## 思路

对每个下标分别统计前缀与后缀的不同元素个数，两者相减得到答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

