# 1175. Prime Arrangements

[LeetCode](https://leetcode.com/problems/prime-arrangements/)

## 思路

在 `1..n` 中，质数只能放在质数下标上，合数（含 1）只能放在非质数下标上。若质数个数为 `p`，则答案为 `p! * (n-p)!`，每一步阶乘都对 `1000000007` 取模。质数个数用试除法统计。

## 复杂度

- 时间：O(n * sqrt(n))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
