# 415. Add Strings

[LeetCode](https://leetcode.com/problems/add-strings/)

## 思路

从末尾逐位相加到静态缓冲区，最后反转。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
