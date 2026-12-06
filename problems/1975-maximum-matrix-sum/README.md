# 1975. Maximum Matrix Sum

[LeetCode](https://leetcode.com/problems/maximum-matrix-sum/)

## 思路

一次操作可以翻转任意两个相邻格子的符号。若负数个数为偶数，可以两两配对把所有负数变成正数，答案为所有元素绝对值之和；若为奇数，则最终必然剩下一个负数，选择绝对值最小的元素承受这个负号即可。

## 复杂度

- 时间：O(m × n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
