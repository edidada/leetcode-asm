# 1401. Circle and Rectangle Overlapping

[LeetCode](https://leetcode.com/problems/circle-and-rectangle-overlapping/)

## 思路

圆心到矩形的最近点：横坐标夹到 `[x1, x2]`，纵坐标夹到 `[y1, y2]`，得到 `(px, py)`。圆与矩形相交当且仅当

\[ (xCenter - px)^2 + (yCenter - py)^2 \le radius^2 \]

全部用整数运算，避免浮点误差。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
