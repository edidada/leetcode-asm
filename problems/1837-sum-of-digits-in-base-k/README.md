# 1837. Sum of Digits in Base K

[LeetCode](https://leetcode.com/problems/sum-of-digits-in-base-k/)

## 思路

进制转换的标准做法：反复用 `n` 除以 `k`，余数就是当前最低位数字，把余数累加，
再用商继续，直到 `n` 为 0。

## 复杂度

- 时间：O(log_k n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
