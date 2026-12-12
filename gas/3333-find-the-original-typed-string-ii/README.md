# 3333. Find the Original Typed String II（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-original-typed-string-ii/)

## 思路

把 `word` 按连续相同字符分段，设第 `i` 段长度为 `L_i`。
原始字符串在每一段中至少保留 1 个字符、至多保留 `L_i` 个，因此方案总数为
`prod(L_i)`（对 1e9+7 取模）。

要求原始长度至少为 `k`，用总数减去长度小于 `k` 的方案数。后者用 DP：
`dp[s]` 表示前若干段恰好选出 `s` 个字符的方案数，转移是一个区间和，
用前缀和优化到 O(k) 每段。若段数已经不小于 `k`，则所有方案都满足条件。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + r·k)，r 为段数
- 空间：O(n + k)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
