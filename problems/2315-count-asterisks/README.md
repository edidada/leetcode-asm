# 2315. Count Asterisks

[LeetCode](https://leetcode.com/problems/count-asterisks/)

## 思路

遍历字符串，用一个标志记录当前是否位于一对 `|` 之间。只在竖线外遇到 `*` 时计数，遇到 `|` 翻转标志。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
