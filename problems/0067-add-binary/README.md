# 67. Add Binary

[LeetCode](https://leetcode.com/problems/add-binary/)

## 思路

从两个字符串末尾逐位相加并进位，向静态缓冲区尾部倒着写，最后返回写指针。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
