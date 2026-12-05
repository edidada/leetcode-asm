# 2710. Remove Trailing Zeros From a String

[LeetCode](https://leetcode.com/problems/remove-trailing-zeros-from-a-string/)

## 思路

先求字符串长度，然后从末尾向前检查：只要最后一个字符是 `'0'` 就把它改成 `'\0'` 并缩短长度。至少保留一位，因此 `"0"` 不会被清空。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
