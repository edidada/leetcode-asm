# 151. Reverse Words in a String

[LeetCode](https://leetcode.com/problems/reverse-words-in-a-string/)

## 思路

从尾部扫描定位每个单词，写入静态缓冲并用单个空格连接。

## 复杂度

- 时间 O(n)，空间 O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
