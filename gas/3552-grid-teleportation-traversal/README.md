# 3552. Grid Teleportation Traversal（GAS 版）

[LeetCode](https://leetcode.com/problems/grid-teleportation-traversal/)

## 思路

四方向移动代价为 1，同字母传送代价为 0，因此使用 0-1 BFS：

- 普通移动把目标格子加入队尾；
- 第一次到达某个字母时，把该字母的所有其他位置加入队首，并把字母标记为已使用；
- 队列用环形数组实现。

预处理时把每个字母的位置串成链表，避免每次扫描整个网格。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(m*n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
