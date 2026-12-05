# 2828. Check if a String Is an Acronym of Words

[LeetCode](https://leetcode.com/problems/check-if-a-string-is-an-acronym-of-words/)

## 思路

缩写长度必须等于单词个数。逐位比较：`s[i]` 必须等于 `words[i]` 的第一个字符。全部满足则为缩写。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
