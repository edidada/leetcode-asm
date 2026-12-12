# 3426. Manhattan Distances of All Arrangements of Pieces（GAS 版）

[LeetCode](https://leetcode.com/problems/manhattan-distances-of-all-arrangements-of-pieces/)

## 思路

网格中所有有序/无序单元格对的距离和可以拆成横向与纵向两部分：

- 纵向：`n^2 * (m^3 - m) / 6`
- 横向：`m^2 * (n^3 - n) / 6`

任意固定的一对单元格会在 `C(m*n-2, k-2)` 种摆法中被同时选中，因此答案就是距离和乘以该组合数，模 `1e9+7`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
