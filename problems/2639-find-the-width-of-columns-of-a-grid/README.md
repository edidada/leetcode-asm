# 2639. Find the Width of Columns of a Grid

[LeetCode](https://leetcode.com/problems/find-the-width-of-columns-of-a-grid/)

## 思路

对每一列遍历所有行，计算每个数字的显示宽度：负数先取绝对值并额外计一位负号，再不断除以 10 统计位数。取该列的最大宽度存入静态结果数组。

## 复杂度

- 时间：O(m * n * log V)，V 为元素绝对值
- 空间：O(n)（静态结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
