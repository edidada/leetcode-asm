# 3725. Count Ways to Choose Coprime Integers from Rows（GAS 版）

[LeetCode](https://leetcode.com/problems/count-ways-to-choose-coprime-integers-from-rows/)

## 思路

设 f(d) 为“每行都选 d 的倍数”的方案数，等于各行 d 的倍数个数的乘积。要求的 gcd 恰好为 1 的方案数就是 sum mu(d) * f(d)（莫比乌斯反演）。元素值 <= 150，d 只需枚举到 150，mu 用试除分解算出，结果对 1e9+7 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(V^2 n)
- 空间：O(V)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
