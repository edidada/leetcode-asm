# 1880. Check if Word Equals Summation of Two Words

[LeetCode](https://leetcode.com/problems/check-if-word-equals-summation-of-two-words/)

## 思路

按题目规则把字母映射为数字：`'a' -> 0`，`'b' -> 1`，……，`'z' -> 25`，并把
字符串当作十进制数逐位累加（`value = value * 10 + digit`）。分别求出三个单词的
数值，判断前两者之和是否等于目标值。

## 复杂度

- 时间：O(n + m + k)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
