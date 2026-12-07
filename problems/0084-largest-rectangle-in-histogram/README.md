# 84. Largest Rectangle in Histogram

[LeetCode](https://leetcode.com/problems/largest-rectangle-in-histogram/)

## 思路

单调递增栈存下标，遇到更矮的柱子就逐个出栈结算以它为高的最大矩形。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
