# 2511. Maximum Enemy Forts That Can Be Captured

[LeetCode](https://leetcode.com/problems/maximum-enemy-forts-that-can-be-captured/)

## 思路

一次遍历，记录上一个非零堡垒的值和下标。只有当相邻两个非零堡垒一个为 `1`、另一个为 `-1`（方向相反）时，它们之间连续的空堡垒 `0` 才能被捕获。捕获数量为下标差减 1，取最大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
