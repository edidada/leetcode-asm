# 1446. Consecutive Characters

[LeetCode](https://leetcode.com/problems/consecutive-characters/)

## 思路

从左到右扫描字符串，若当前字符与前一个相同，当前连续长度加一；否则重置为 1。过程中维护最大连续长度。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
