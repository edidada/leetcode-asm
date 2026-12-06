# 172. Factorial Trailing Zeroes

[LeetCode](https://leetcode.com/problems/factorial-trailing-zeroes/)

## 思路

尾零个数等于 n/5 + n/25 + n/125 + ...

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
