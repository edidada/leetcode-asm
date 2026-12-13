# 289. Game of Life

[LeetCode](https://leetcode.com/problems/game-of-life/)

## 思路

一次遍历用两个 bit 存两份状态（低位原状态、次低位新状态），遍历完整体右移一位，省掉额外矩阵。

## 复杂度

- 时间 O(mn)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
