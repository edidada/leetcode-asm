# 500. Keyboard Row

[LeetCode](https://leetcode.com/problems/keyboard-row/)

## 思路

先建 26 个字母到键盘行号（1/2/3）的映射表，再检查每个单词的所有字母是否同一行。

## 复杂度

- 时间 O(总字符数)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
