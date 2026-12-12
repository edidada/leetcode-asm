# 1401. Circle and Rectangle Overlapping（GAS 版）

[LeetCode](https://leetcode.com/problems/circle-and-rectangle-overlapping/)

## 思路

圆心到矩形的最近点：横坐标夹到 `[x1, x2]`，纵坐标夹到 `[y1, y2]`，得到 `(px, py)`。圆与矩形相交当且仅当

\[ (xCenter - px)^2 + (yCenter - py)^2 \le radius^2 \]

全部用整数运算，避免浮点误差。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
