# 1034. Coloring A Border（GAS 版）

[LeetCode](https://leetcode.com/problems/coloring-a-border/)

## 思路

1. 把 `grid` 深拷贝到返回矩阵。
2. 用「反复传播」标记连通块：只要某个格子的值等于 `(row, col)` 处的值，且四邻里有已标记的格子，就标记它；循环到不再变化为止（等价于 BFS，但不需要队列，代码更短）。
3. 遍历连通块，凡是位于矩阵边界、或四邻中存在不同值的格子，就是该连通块的边界，染成 `color`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(连通块直径 · 格子数)
- 空间：O(格子数)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。