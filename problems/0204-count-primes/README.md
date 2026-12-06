# 204. Count Primes

[LeetCode](https://leetcode.com/problems/count-primes/)

## 思路

埃氏筛：从 2 开始把倍数标记为合数，最后统计未标记个数。

## 复杂度

- 时间：O(n log log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
