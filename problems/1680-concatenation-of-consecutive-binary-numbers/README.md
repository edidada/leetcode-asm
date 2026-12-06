# 1680. Concatenation of Consecutive Binary Numbers

[LeetCode](https://leetcode.com/problems/concatenation-of-consecutive-binary-numbers/)

## 思路

按顺序处理 `1..n`。用 `bsr` 指令得到当前数字的位长，把已构造的结果左移
该位长，再加上当前数字，相当于在二进制末尾拼接。每步对 `1e9+7` 取模。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
