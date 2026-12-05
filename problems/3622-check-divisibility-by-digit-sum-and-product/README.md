# 3622. Check Divisibility by Digit Sum and Product

[LeetCode](https://leetcode.com/problems/check-divisibility-by-digit-sum-and-product/)

## 思路

逐位取出数字，累加得到各位数字之和，累乘得到各位数字之积。若 `n` 能被 `sum + product` 整除则返回 `true`。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
