# 1275. Find Winner on a Tic Tac Toe Game（GAS 版）

[LeetCode](https://leetcode.com/problems/find-winner-on-a-tic-tac-toe-game/)

## 思路

用 3x3 棋盘模拟落子，偶数步为 A、奇数步为 B，最后检查三行三列两条对角线。

## GAS 要点

- 棋盘用 4 字节元素便于按 row*3+col 直接寻址；结果字符串放 .rodata。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
