# 1275. Find Winner on a Tic Tac Toe Game

[LeetCode](https://leetcode.com/problems/find-winner-on-a-tic-tac-toe-game/)

## 思路

用大小为 9 的静态数组模拟 3x3 棋盘。按顺序落子，偶数步写 A（1），奇数步写 B（2）。
所有落子完成后检查 3 行、3 列以及两条对角线。
若无人获胜，走满 9 步返回 `Draw`，否则返回 `Pending`。

## 复杂度

- 时间：O(movesSize)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
