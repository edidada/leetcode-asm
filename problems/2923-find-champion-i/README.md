# 2923. Find Champion I

[LeetCode](https://leetcode.com/problems/find-champion-i/)

## 思路

`grid[i][j] == 1` 表示队伍 `i` 强于队伍 `j`。冠军必须强于其他所有队伍，因此冠军那一行除对角线的 0 外应全部为 1，也就是该行 1 的个数等于 `n - 1`。逐行检查并返回满足条件的行号。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
