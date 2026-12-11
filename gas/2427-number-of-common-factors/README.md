# 2427. Number of Common Factors（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-common-factors/)

## 思路

两个数的公因数集合等于它们最大公约数的因数集合。先用辗转相除法求 `gcd(a, b)`，再枚举 1..gcd 中能整除 gcd 的数并计数。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log min(a,b) + gcd(a,b))
- 空间：O(1)

