# 3623. Count Number of Trapezoids I（GAS 版）

[LeetCode](https://leetcode.com/problems/count-number-of-trapezoids-i/)

## 思路

水平梯形必须有一对平行于 x 轴的边，也就是两个底边分别位于两条不同的水平线（不同的 `y`）上。

1. 按 `y` 坐标排序并分组；
2. 若某个 `y` 上有 `v` 个点，这一层可以形成 `C(v,2)` 条水平边；
3. 当前层的每条边都能与之前所有层的任意一条边组成一个梯形，因此累加 `t * s`，其中 `s` 是之前各层边数之和，`t` 是当前层边数；
4. 全程对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
