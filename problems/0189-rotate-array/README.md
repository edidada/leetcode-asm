# 189. Rotate Array

[LeetCode](https://leetcode.com/problems/rotate-array/)

## 思路

三次反转：整体反转、前 k 反转、后 n-k 反转；k 先对 n 取模。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
