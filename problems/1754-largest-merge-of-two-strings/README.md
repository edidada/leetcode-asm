# 1754. Largest Merge Of Two Strings

[LeetCode](https://leetcode.com/problems/largest-merge-of-two-strings/)

## 思路

贪心合并：每次比较两个字符串剩余后缀的字典序，取较大后缀的首字符。后缀完全相同时
任取一个。由于要返回字符串，结果写入模块内的静态缓冲区。

## 复杂度

- 时间：O((n + m)^2)（每次比较后缀最坏 O(n + m)）
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
