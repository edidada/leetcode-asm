# 1941. Check if All Characters Have Equal Number of Occurrences

[LeetCode](https://leetcode.com/problems/check-if-all-characters-have-equal-number-of-occurrences/)

## 思路

用长度 26 的计数数组统计每个字母出现次数。
随后遍历数组，记下第一个非零次数，检查其余非零次数是否都与之相等。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
