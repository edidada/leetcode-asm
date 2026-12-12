# 3813. Vowel-Consonant Score

[LeetCode](https://leetcode.com/problems/vowel-consonant-score/)

## 思路

逐字符判断：`a`..`z` 内且属于 `aeiou` 记元音，其余字母记辅音，空格与数字跳过；最后 `c > 0 ? v / c : 0`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
