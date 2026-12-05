# 1750. Minimum Length of String After Deleting Similar Ends

[LeetCode](https://leetcode.com/problems/minimum-length-of-string-after-deleting-similar-ends/)

## 思路

使用左右两个指针。当两端字符相同时，记下该字符，分别从左右两端删除所有相同字符。重复直到两端字符不同或左指针超过右指针。最后返回剩余区间长度。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
