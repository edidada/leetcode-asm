# 1926. Nearest Exit from Entrance in Maze（GAS 版）

[LeetCode](https://leetcode.com/problems/nearest-exit-from-entrance-in-maze/)

## 思路

从入口 BFS，第一次到达边界空格即为最近出口，入口本身不算出口。

## GAS 要点

- 队列与访问表用静态数组，格子编码为 r*cols+c；方向表放在只读段。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(m*n)
