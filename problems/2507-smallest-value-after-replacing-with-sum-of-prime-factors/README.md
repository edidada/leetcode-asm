# 2507. Smallest Value After Replacing With Sum of Prime Factors

[LeetCode](https://leetcode.com/problems/smallest-value-after-replacing-with-sum-of-prime-factors/)

## 思路

按重数分解质因数并求和，把 `n` 替换为该和，重复直到不再变化。

逐次用 `d = 2, 3, ...` 试除；当 `d * d > x` 时，若 `x > 1` 则剩余部分本身
是质数，直接加入。不动点只可能是质数或 4。

## 复杂度

- 时间：O(n sqrt(n))（实际远小于此）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
