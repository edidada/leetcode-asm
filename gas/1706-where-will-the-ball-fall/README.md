# 1706. Where Will the Ball Fall（GAS 版）

[LeetCode](https://leetcode.com/problems/where-will-the-ball-fall/)

## 思路

对每一列逐行模拟：向右需右邻也是 1，向左需左邻也是 -1，否则卡住。

## GAS 要点

- 边界先判越界再取邻居；成功到达底部时记录最终列号，失败记 -1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(n)
