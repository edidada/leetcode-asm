# 2389. Longest Subsequence With Limited Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-subsequence-with-limited-sum/)

## 思路

nums 升序排序后做前缀和，每个查询在前缀和上二分出不超过查询值的最大长度。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n+m) log n)
- 空间：O(n)

