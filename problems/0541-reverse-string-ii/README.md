# 541. Reverse String II

[LeetCode](https://leetcode.com/problems/reverse-string-ii/)

## 思路

以 2k 为块原地反转每块的前 min(k, 剩余) 个字符，直接返回原指针。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
