# 557. Reverse Words in a String III

[LeetCode](https://leetcode.com/problems/reverse-words-in-a-string-iii/)

## 思路

原地处理：定位每个单词的起止下标，用双指针就地翻转字符，空格位置保持不变。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
