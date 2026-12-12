# 1222. Queens That Can Attack the King（GAS 版）

[LeetCode](https://leetcode.com/problems/queens-that-can-attack-the-king/)

## 思路

棋盘固定 8×8，先把所有皇后标到一个 8×8 的表里。

从国王所在格出发，沿 8 个方向逐格前进：

- 越界就换下一个方向；
- 遇到第一个皇后就记录坐标，然后换方向（同一方向后面的皇后被挡住）。

最多 8 个答案（每个方向一个）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)（棋盘定长）
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。