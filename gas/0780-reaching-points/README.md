# 780. Reaching Points（GAS 版）

[LeetCode](https://leetcode.com/problems/reaching-points/)

## 思路

从终点反向走：`(tx,ty)` 每步只能由较大的坐标减去较小的坐标还原。直接循环会超时，用取模一次跳到合法范围。若一侧已等于起点，检查另一侧差值能否被起点整除。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log max(tx,ty))
- 空间：O(1)

