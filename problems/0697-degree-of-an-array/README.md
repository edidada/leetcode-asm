# 697. Degree of an Array

[LeetCode](https://leetcode.com/problems/degree-of-an-array/)

## 思路

数组的「度」是任意元素出现的最大次数。最短子数组必须包含某个度最大元素的全部出现位置，因此长度就是该元素**末次下标 - 首次下标 + 1**。对所有达到度的元素取最小跨度。

实现上开三张长度 50000 的静态表：首次下标（初值 -1）、出现次数、末次下标。扫一遍填表，再扫两遍求度与最短跨度。

## 复杂度

- 时间：O(n + V)，V = 50000
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
