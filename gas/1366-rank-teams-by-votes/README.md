# 1366. Rank Teams by Votes（GAS 版）

[LeetCode](https://leetcode.com/problems/rank-teams-by-votes/)

## 思路

把每个队看作一个长度为 `m`（队伍数）的向量：第 `i` 个分量是它在第 `i` 名上获得的票数。

排序规则就是向量的字典序比较（先比第 0 名票数，再比第 1 名……），向量完全相同则字母小的排前面。队伍数最多 26，直接选择排序即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·m + m²·26)
- 空间：O(26·m)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
