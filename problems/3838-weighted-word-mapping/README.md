# 3838. Weighted Word Mapping

[LeetCode](https://leetcode.com/problems/weighted-word-mapping/)

## 思路

逐词累加每个字母的权重，取模 26 后用 `25 - r` 映射到逆序字母表，最后拼成一个字符串返回。

## 复杂度

- 时间：O(总字符数)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
