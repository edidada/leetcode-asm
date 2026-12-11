# 2521. Distinct Prime Factors of Product of Array（GAS 版）

[LeetCode](https://leetcode.com/problems/distinct-prime-factors-of-product-of-array/)

## 思路

整个数组乘积的质因数集合，就是每个元素质因数集合的并集（乘积本身可能很大，
但值域上界只有 1000，不需要真的计算乘积）。

对每个 `nums[i]` 试除分解，把得到的质因数标记到布尔数组，最后统计标记数量。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n sqrt(V))，V 为元素上界
- 空间：O(V)

