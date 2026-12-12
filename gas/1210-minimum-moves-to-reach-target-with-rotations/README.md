# 1210. Minimum Moves to Reach Target with Rotations（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-moves-to-reach-target-with-rotations/)

## 思路

蛇始终占据两个相邻格子，用 `(r, c, o)` 描述：

- `o = 0` 水平，占 `(r,c)` 与 `(r,c+1)`；
- `o = 1` 垂直，占 `(r-1,c)` 与 `(r,c)`（记录底行）。

合法的单步动作：

- 水平：右移一格（检查 `(r,c+2)` 为空）；
- 垂直：下移一格（检查 `(r+1,c)` 为空）；
- 旋转：以某一端格为轴转 90°，水平可转到下方相邻列的两条垂直位置，垂直可转到本行/上一行的水平位置，均需检查腾出的格子为空。

BFS 求最少步数，终点是 `(n-1, m-2, 水平)`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·m)
- 空间：O(n·m)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
