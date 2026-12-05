# 1768. Merge Strings Alternately

[LeetCode](https://leetcode.com/problems/merge-strings-alternately/)

## 思路

用两个指针分别遍历 `word1` 和 `word2`，每次各取一个字符写入静态结果缓冲区。
当其中一个字符串结束时，把另一个字符串剩余部分直接追加，最后补上结束符。

## 复杂度

- 时间：O(n + m)，n、m 为两个字符串长度
- 空间：O(n + m)，使用固定大小的静态缓冲区

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
