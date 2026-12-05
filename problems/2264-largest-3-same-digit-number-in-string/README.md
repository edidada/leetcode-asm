# 2264. Largest 3-Same-Digit Number in String

[LeetCode](https://leetcode.com/problems/largest-3-same-digit-number-in-string/)

## 思路

遍历所有长度为 3 的子串，检查三个字符是否相同；相同则用其数字值更新最大值。最后把最大值格式化为 3 个相同字符的字符串，若不存在则返回空字符串。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
