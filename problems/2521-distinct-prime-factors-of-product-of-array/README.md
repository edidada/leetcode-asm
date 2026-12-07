# 2521. Distinct Prime Factors of Product of Array

[LeetCode](https://leetcode.com/problems/distinct-prime-factors-of-product-of-array/)

## 思路

整个数组乘积的质因数集合，就是每个元素质因数集合的并集（乘积本身可能很大，
但值域上界只有 1000，不需要真的计算乘积）。

对每个 `nums[i]` 试除分解，把得到的质因数标记到布尔数组，最后统计标记数量。

## 复杂度

- 时间：O(n sqrt(V))，V 为元素上界
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
