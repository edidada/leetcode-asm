# 3264. Final Array State After K Multiplication Operations I

[LeetCode](https://leetcode.com/problems/final-array-state-after-k-multiplication-operations-i/)

## 思路

直接模拟 `k` 次操作：每次线性扫描找到最小值（相同取最靠前的下标），将其乘以 `multiplier`。结果存放在静态数组中返回。

## 复杂度

- 时间：O(k * n)
- 空间：O(n)（静态结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
