# 2658. Maximum Number of Fish in a Grid

[LeetCode](https://leetcode.com/problems/maximum-number-of-fish-in-a-grid/)

## 思路

遍历每个格子，遇到有鱼的格子就用显式栈做 DFS 洪水填充：累加鱼数并清零已访问格子，同时把上下左右的相邻水域压栈。每块连通水域的鱼数和取最大值。位置编码为 `r * 1024 + c`，避免除法。

## 复杂度

- 时间：O(m * n)
- 空间：O(m * n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
