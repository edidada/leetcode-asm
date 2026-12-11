# 2413. Smallest Even Multiple（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-even-multiple/)

## 思路

要求同时是 `n` 的倍数和 2 的倍数。若 `n` 本身是偶数，最小公倍数就是 `n`；否则为 `2n`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

