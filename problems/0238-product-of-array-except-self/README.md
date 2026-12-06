# 238. Product of Array Except Self

[LeetCode](https://leetcode.com/problems/product-of-array-except-self/)

## 思路

先在输出数组里存前缀积，再从右往左乘上后缀积，不使用除法。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
