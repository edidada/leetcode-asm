# 1447. Simplified Fractions

[LeetCode](https://leetcode.com/problems/simplified-fractions/)

## 思路

枚举 1 <= num < den <= n 的所有组合，用辗转相除法求 gcd，只有互质时才把 
um/den 写入字符池并收集指针。

## 复杂度

- 时间：O(n^2 log n)
- 空间：O(n^2)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
