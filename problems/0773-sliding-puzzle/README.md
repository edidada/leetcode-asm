# 773. Sliding Puzzle

[LeetCode](https://leetcode.com/problems/sliding-puzzle/)

## 思路

2×3 棋盘的状态用 6 进制整数编码（第 i 位是格子 i 的数字），全部状态只有 6^6 = 46656 个。从初始状态 BFS 到目标 7465（`[1,2,3,4,5,0]`）。一次移动等价于把 0 与相邻格互换，可直接在编码上做：`newv = v + digit(p) * (6^p - 6^z)`，无需解码重编码。

## 复杂度

- 时间：O(6^6)
- 空间：O(6^6)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。