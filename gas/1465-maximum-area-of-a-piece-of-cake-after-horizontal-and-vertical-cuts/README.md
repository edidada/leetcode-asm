# 1465. Maximum Area of a Piece of Cake After Horizontal and Vertical Cuts（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-area-of-a-piece-of-cake-after-horizontal-and-vertical-cuts/)

## 思路

一块蛋糕的面积由"横向最大间隔 × 纵向最大间隔"决定，两个方向互相独立。

把横切线排序，依次比较 `cuts[0] - 0`、`cuts[i] - cuts[i-1]`、`h - cuts[last]` 取最大值；纵切线同理用 `w`。两个最大间隔相乘后对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + m log m)
- 空间：O(1)

实现细节：用 `qsort`（`wrt ..plt`）排序，模乘用 64 位 `div`。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
