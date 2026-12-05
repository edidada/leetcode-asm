# 1688. Count of Matches in Tournament

[LeetCode](https://leetcode.com/problems/count-of-matches-in-tournament/)

## 思路

每进行一场比赛就淘汰一支队伍，要从 n 支队伍中决出唯一冠军，必须淘汰 n - 1 支队伍，因此总比赛场数恒为 n - 1。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
