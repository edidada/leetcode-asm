# 3325. Count Substrings With K-Frequency Characters I（GAS 版）

[LeetCode](https://leetcode.com/problems/count-substrings-with-k-frequency-characters-i/)

## 思路

用全部子串数减去“每个字符出现次数都小于 `k`”的子串数。

后者用滑动窗口统计：右端点不断右移并更新计数；只要刚加入的字符计数
达到 `k`，就左移左端点直到它重新小于 `k`。此时以 `r` 结尾的合法子串数为
`r - l + 1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
