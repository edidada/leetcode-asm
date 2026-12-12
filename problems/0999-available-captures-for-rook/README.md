# 999. Available Captures for Rook

[LeetCode](https://leetcode.com/problems/available-captures-for-rook/)

## 思路

先在 8x8 棋盘上定位白车，然后沿四个方向逐格前进：空格继续，遇到黑兵计数并停止，遇到主教或其他棋子直接停止。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
