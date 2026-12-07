# 54. Spiral Matrix

[LeetCode](https://leetcode.com/problems/spiral-matrix/)

## 思路

四条边界向内收缩，依次走完上边、右边、下边、左边，走之前重新判断边界是否交叉。

## 复杂度

- 时间：O(m*n)
- 空间：O(1) 额外

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
