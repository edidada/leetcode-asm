# 1281. Subtract the Product and Sum of Digits of an Integer

[LeetCode](https://leetcode.com/problems/subtract-the-product-and-sum-of-digits-of-an-integer/)

## 思路

用除以 10 取余的方式逐位分解整数，分别累乘和累加每一位数字，最后用乘积减去和返回。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
