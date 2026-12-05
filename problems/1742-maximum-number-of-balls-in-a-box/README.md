# 1742. Maximum Number of Balls in a Box

[LeetCode](https://leetcode.com/problems/maximum-number-of-balls-in-a-box/)

## 思路

球 `x` 会被放入编号为 `x` 的十进制数位和的盒子。遍历 `[lowLimit, highLimit]`，对每个数求数位和并累加对应盒子的计数，同时维护所有盒子中的最大计数。

## 复杂度

- 时间：O((highLimit - lowLimit + 1) × log highLimit)
- 空间：O(1)（数位和上界固定，缓冲区 128 项）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
