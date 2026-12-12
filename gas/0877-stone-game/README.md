# 877. Stone Game（GAS 版）

[LeetCode](https://leetcode.com/problems/stone-game/)

## 思路

堆数为偶数时，所有奇数下标的堆与偶数下标的堆各占一半。先手第一步就能锁定总和较大的那一组（用两端通吃的方式），且每轮总能把局面维持在该组内，因此先手必胜。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
