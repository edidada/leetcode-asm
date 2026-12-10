# 2207. Maximize Number of Subsequences in a String（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-number-of-subsequences-in-a-string/)

## 思路

一次插入只有两种最优选择：在开头插入 `pattern[0]`，新增的子序列数等于
`text` 中 `pattern[1]` 的个数；或在末尾插入 `pattern[1]`，新增数等于
`pattern[0]` 的个数。先扫描一遍统计已有子序列数（遇到 `pattern[1]` 就把
之前出现的 `pattern[0]` 数量累加），最后加上两者中的较大值。

若两个字符相同，则问题变成从 `c` 个相同字符中选一对，答案为 `c*(c+1)/2`。

## GAS 要点

- 比较结果用 cmov 做无分支选择。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

