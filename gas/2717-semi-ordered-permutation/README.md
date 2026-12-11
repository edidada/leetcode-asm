# 2717. Semi-Ordered Permutation（GAS 版）

[LeetCode](https://leetcode.com/problems/semi-ordered-permutation/)

## 思路

找到 1 和 n 的位置。若 1 在 n 左侧，移动次数为 `pos1 + (n-1-posn)`；否则两者交换时少一次。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

