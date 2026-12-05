# 1897. Redistribute Characters to Make All Strings Equal

[LeetCode](https://leetcode.com/problems/redistribute-characters-to-make-all-strings-equal/)

## 思路

字符可以在所有字符串之间任意移动，因此只需看每种字母的总出现次数。要让 `n` 个
字符串完全相同，每个字符串分到的同种字母数必须相等，所以每种字母的总次数必须
能被 `n` 整除。

## 复杂度

- 时间：O(总字符数)
- 空间：O(1)，固定 26 个计数

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
