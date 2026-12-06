# 2085. Count Common Words With One Occurrence

[LeetCode](https://leetcode.com/problems/count-common-words-with-one-occurrence/)

## 思路

遍历 `words1` 的每个单词，用朴素字符串比较分别统计它在 `words1` 和 `words2` 中出现的次数。若两个次数都恰好为 1，则该单词符合条件，答案加一。

## 复杂度

- 时间：O(n · m · L)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
