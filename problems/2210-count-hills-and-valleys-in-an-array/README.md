# 2210. Count Hills and Valleys in an Array

[LeetCode](https://leetcode.com/problems/count-hills-and-valleys-in-an-array/)

## 思路

先扫描一遍，把相邻的重复值压缩掉（题目规定相邻相等不算峰谷）。压缩后的
数组里，一个位置是山峰当且仅当它严格大于左右邻居，是山谷当且仅当严格
小于左右邻居。统计这两类位置即可。

## 复杂度

- 时间：O(n)
- 空间：O(n)（压缩数组的静态缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
