# 2027. Minimum Moves to Convert String（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-moves-to-convert-string/)

## 思路

贪心：遇到 X 就用一次操作覆盖当前位置及后两个字符，然后跳过三个位置。

## GAS 要点

- 非 X 位置只前进一步；末尾越界自然结束。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
