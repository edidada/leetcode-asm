# 3688. Bitwise OR of Even Numbers in an Array

[LeetCode](https://leetcode.com/problems/bitwise-or-of-even-numbers-in-an-array/)

## 思路

遍历数组，判断每个数的最低位。最低位为 0 时说明是偶数，将其按位或到答案中；奇数直接跳过。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
