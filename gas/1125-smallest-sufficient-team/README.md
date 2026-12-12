# 1125. Smallest Sufficient Team（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-sufficient-team/)

## 思路

`req_skills` 至多 16 个，可以把技能集合压成一个整数的位掩码。

1. 每个人先算出自己的技能掩码 `mask[p]`。
2. 设 `dp[S]` 为覆盖技能集合 `S` 所需的最少人数，`dp[0] = 0`。
3. 按 `S` 从小到大转移：对每个人 `p`，`T = S | mask[p]`，若 `dp[T] > dp[S] + 1` 就更新，并记录 `prev[T] = S`、`who[T] = p`。因为 `T ⊇ S` 且 `T != S` 时 `T > S`，顺序枚举即可。
4. 从满集 `(1<<rs)-1` 沿 `prev` 回溯，得到人员列表。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2^rs · ps)（建表 O(ps · 技能数 · rs · 串长)）
- 空间：O(2^rs)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。