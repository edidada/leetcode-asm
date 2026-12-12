# 1222. Queens That Can Attack the King

[LeetCode](https://leetcode.com/problems/queens-that-can-attack-the-king/)

## 思路

棋盘固定 8×8，先把所有皇后标到一个 8×8 的表里。

从国王所在格出发，沿 8 个方向逐格前进：

- 越界就换下一个方向；
- 遇到第一个皇后就记录坐标，然后换方向（同一方向后面的皇后被挡住）。

最多 8 个答案（每个方向一个）。

## 复杂度

- 时间：O(1)（棋盘定长）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。