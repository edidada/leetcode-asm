# 1822. Sign of the Product of an Array

[LeetCode](https://leetcode.com/problems/sign-of-the-product-of-an-array/)

## 思路

不需要真的计算乘积，只需统计负数的个数：一旦遇到 `0` 直接返回 `0`；否则负数
个数为奇数返回 `-1`，为偶数返回 `1`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
