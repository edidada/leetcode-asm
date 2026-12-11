# 2481. Minimum Cuts to Divide a Circle（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cuts-to-divide-a-circle/)

## 思路

当 `n == 1` 时不需要任何切割；当 `n >= 2` 时，从圆心向圆周的 `n` 个等分点各切一刀即可得到 `n` 块，因此答案为 `n`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

