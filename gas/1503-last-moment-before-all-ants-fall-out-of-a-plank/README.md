# 1503. Last Moment Before All Ants Fall Out of a Plank（GAS 版）

[LeetCode](https://leetcode.com/problems/last-moment-before-all-ants-fall-out-of-a-plank/)

## 思路

相撞的蚂蚁等价于互相穿过，答案就是向左蚂蚁的最大位置与 n 减去向右蚂蚁最小位置中的较大者。

## GAS 要点

- 两趟扫描分别取 max(pos) 与 max(n-pos)，共享同一个累加器。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
