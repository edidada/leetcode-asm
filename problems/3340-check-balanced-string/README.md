# 3340. Check Balanced String

[LeetCode](https://leetcode.com/problems/check-balanced-string/)

## 思路

遍历字符串，把偶数下标和奇数下标上的数字分别累加，最后判断两个和是否相等。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
