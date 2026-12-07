# 3184. Count Pairs That Form a Complete Day I

[LeetCode](https://leetcode.com/problems/count-pairs-that-form-a-complete-day-i/)

## 思路

枚举所有下标对 `(i, j)` 且 `i < j`，把两个小时数相加，若和能被 24 整除就计数。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
