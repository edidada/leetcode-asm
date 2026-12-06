# 1018. Binary Prefix Divisible By 5

[LeetCode](https://leetcode.com/problems/binary-prefix-divisible-by-5/)

## 思路

从左到右滚动余数：rem = (rem * 2 + bit) % 5，余数为 0 即该前缀能被 5 整除。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
