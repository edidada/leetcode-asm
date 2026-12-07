# 2914. Minimum Number of Changes to Make Binary String Beautiful

[LeetCode](https://leetcode.com/problems/minimum-number-of-changes-to-make-binary-string-beautiful/)

## 思路

长度为偶数的二进制字符串是美丽的，当且仅当它可以切成若干长度为偶数的块，且每块内 0 和 1 的个数相等。按两个字符一组划分，每组若两个字符不同就需要修改一次，把不同的都改掉后每组都是 `00` 或 `11`，满足条件。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
