# 2507. Smallest Value After Replacing With Sum of Prime Factors（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-value-after-replacing-with-sum-of-prime-factors/)

## 思路

按重数分解质因数并求和，把 `n` 替换为该和，重复直到不再变化。

逐次用 `d = 2, 3, ...` 试除；当 `d * d > x` 时，若 `x > 1` 则剩余部分本身
是质数，直接加入。不动点只可能是质数或 4。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n sqrt(n))（实际远小于此）
- 空间：O(1)

