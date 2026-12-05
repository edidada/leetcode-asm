# 2351. First Letter to Appear Twice

[LeetCode](https://leetcode.com/problems/first-letter-to-appear-twice/)

## 思路

用长度 26 的计数数组记录每个小写字母出现次数。从左到右扫描字符串，某个字母的计数第一次变成 2 时立即返回该字母。

## 复杂度

- 时间：O(n)
- 空间：O(1)（固定 26 个计数）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
