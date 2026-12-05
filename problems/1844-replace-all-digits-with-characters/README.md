# 1844. Replace All Digits with Characters

[LeetCode](https://leetcode.com/problems/replace-all-digits-with-characters/)

## 思路

题目保证字符串形如 `字母 数字 字母 数字 ...`。从下标 1 开始，每隔一个位置处理：
把数字字符减去 `'0'` 得到偏移量，加到前一个字母上，再写回原位置。直接原地修改
并返回原指针。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
