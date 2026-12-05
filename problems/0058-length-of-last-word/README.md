# 58. Length of Last Word

[LeetCode](https://leetcode.com/problems/length-of-last-word/)

## 思路

先定位字符串末尾，跳过尾部空格，再向前统计最后一个单词的长度。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
