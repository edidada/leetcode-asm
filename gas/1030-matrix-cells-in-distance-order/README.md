# 1030. Matrix Cells in Distance Order（GAS 版）

[LeetCode](https://leetcode.com/problems/matrix-cells-in-distance-order/)

## 思路

曼哈顿距离最大只有 `rows + cols - 2`，因此按 `d = 0, 1, 2, ...` 逐层扫描整个网格，把距离恰好等于 `d` 的格子依次追加。扫描顺序是行优先，同一距离内的相对顺序与官方一致。

返回结构按 LeetCode 约定：`malloc` 一块 `n x 2` 的坐标缓冲、一块 `n` 个指针的数组、一块 `n` 个列宽数组。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((rows + cols) · rows · cols)
- 空间：O(rows · cols)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。