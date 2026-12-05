# 1952. Three Divisors

[LeetCode](https://leetcode.com/problems/three-divisors/)

## 思路

只有完全平方数（且平方根为质数）才恰好有 3 个因子：1、平方根、自身。
实现上直接枚举 `i` 从 1 到 `sqrt(n)`，成对统计因子个数，最后判断是否为 3。

## 复杂度

- 时间：O(sqrt(n))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
