# 3120. Count the Number of Special Characters I

[LeetCode](https://leetcode.com/problems/count-the-number-of-special-characters-i/)

## 思路

用两个长度为 26 的集合分别记录出现过的小写和大写字母，最后统计两种形式都出现过的字母数量。

## 复杂度

- 时间：O(n)
- 空间：O(1)（两个 26 字节的固定集合）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
