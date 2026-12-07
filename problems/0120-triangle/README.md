# 120. Triangle

[LeetCode](https://leetcode.com/problems/triangle/)

## 思路

自底向上滚动 DP：每一步取下方相邻两格较小者再加当前格。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
