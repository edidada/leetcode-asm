# 2682. Find the Losers of the Circular Game

[LeetCode](https://leetcode.com/problems/find-the-losers-of-the-circular-game/)

## 思路

从朋友 1 开始，第 i 次传球走 i * k 步（对 n 取模）。用一个布尔数组记录谁拿到过球，当球传回已经访问过的人时停止，最后收集从未访问过的编号。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
