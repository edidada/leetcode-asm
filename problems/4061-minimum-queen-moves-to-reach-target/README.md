# 4061. Minimum Queen Moves to Reach Target

[LeetCode](https://leetcode.com/problems/minimum-queen-moves-to-reach-target/)

## 思路

起点等于终点为 0；同行、同列或同行列差的绝对值相等（同对角线）为 1；否则在 8×8 棋盘上两步必达。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
