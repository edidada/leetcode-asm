# 3305. Count of Substrings Containing Every Vowel and K Consonants I（GAS 版）

[LeetCode](https://leetcode.com/problems/count-of-substrings-containing-every-vowel-and-k-consonants-i/)

## 思路

设 `atMost(t)` 为“包含全部 5 个元音且辅音数不超过 `t`”的子串数，则
答案 = `atMost(k) - atMost(k-1)`。

`atMost` 用滑动窗口实现：窗口 `[l, r]` 内辅音数始终不超过 `t`，
同时记录每个元音最后出现的位置。合法左端点必须不小于 `l`，
且不大于所有元音最后出现位置的最小值，因此每次累加
`min(last) - l + 1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
