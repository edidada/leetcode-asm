# 4010. Maximize Pair Strength Using GCD

[LeetCode](https://leetcode.com/problems/maximize-pair-strength-using-gcd/)

## 思路

强度化简为 `(a/gcd) * (b/gcd)`，枚举所有点对用 64 位乘法取最大值。

## 复杂度

- 时间：O(n^2 log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
