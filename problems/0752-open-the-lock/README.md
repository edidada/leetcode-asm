# 752. Open the Lock

[LeetCode](https://leetcode.com/problems/open-the-lock/)

## 思路

把四位密码压缩成 0..9999 的整数状态，从 0000 开始按层 BFS；每个状态展开 8 个邻居（某一位 +1 或 -1，循环 0-9），死锁状态与已访问状态直接跳过，第一次命中目标状态时的层数即最少转动次数。

## 复杂度

- 时间：O(10000 * 8)
- 空间：O(10000)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。