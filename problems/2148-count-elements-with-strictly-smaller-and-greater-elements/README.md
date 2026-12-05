# 2148. Count Elements With Strictly Smaller and Greater Elements

[LeetCode](https://leetcode.com/problems/count-elements-with-strictly-smaller-and-greater-elements/)

## 思路

一个元素同时存在严格更小和严格更大的元素，当且仅当它既不等于数组最小值也不等于数组最大值。先扫描一遍求 min/max，再扫描一遍计数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
