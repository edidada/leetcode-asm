# 3775. Reverse Words With Same Vowel Count

[LeetCode](https://leetcode.com/problems/reverse-words-with-same-vowel-count/)

## 思路

复制到静态缓冲区后先数首词元音数，再逐词统计元音：与首词相同就双指针原地反转，否则保持原样，最后返回缓冲区。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
