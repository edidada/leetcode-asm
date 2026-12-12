# 3861. Minimum Capacity Box

[LeetCode](https://leetcode.com/problems/minimum-capacity-box/)

## 思路

一次线性扫描，维护「能装下道具的最小容量」及其下标；容量相同不替换，保证下标最小，没有可用的返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
