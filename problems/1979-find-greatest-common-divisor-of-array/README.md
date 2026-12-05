# 1979. Find Greatest Common Divisor of Array

[LeetCode](https://leetcode.com/problems/find-greatest-common-divisor-of-array/)

## 思路

先一遍扫描得到数组的最小值和最大值，再对二者做欧几里得算法：
反复用较小数去除较大数，直到余数为 0，最后的除数即最大公约数。

## 复杂度

- 时间：O(n + log(max))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
