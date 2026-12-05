# 1684. Count the Number of Consistent Strings

[LeetCode](https://leetcode.com/problems/count-the-number-of-consistent-strings/)

## 思路

先建立 allowed 字母的查找表，再检查每个单词的每个字符。

## 复杂度

- 时间：O(total chars)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
