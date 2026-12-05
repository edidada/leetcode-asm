# 1662. Check If Two String Arrays are Equivalent

[LeetCode](https://leetcode.com/problems/check-if-two-string-arrays-are-equivalent/)

## 思路

把两个字符串数组分别拼接到静态缓冲区，再逐字节比较。

## 复杂度

- 时间：O(n+m)
- 空间：O(n+m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
