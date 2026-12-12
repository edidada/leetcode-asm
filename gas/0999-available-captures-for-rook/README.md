# 999. Available Captures for Rook（GAS 版）

[LeetCode](https://leetcode.com/problems/available-captures-for-rook/)

## 思路

先在 8x8 棋盘上定位白车，然后沿四个方向逐格前进：空格继续，遇到黑兵计数并停止，遇到主教或其他棋子直接停止。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
