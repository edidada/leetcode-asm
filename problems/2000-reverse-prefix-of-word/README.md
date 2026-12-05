# 2000. Reverse Prefix of Word

[LeetCode](https://leetcode.com/problems/reverse-prefix-of-word/)

## 思路

从左往右找到 `ch` 第一次出现的位置 `idx`，然后用双指针原地反转
`word[0..idx]`。若不存在 `ch`，直接返回原字符串。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
