# 1266. Minimum Time Visiting All Points

[LeetCode](https://leetcode.com/problems/minimum-time-visiting-all-points/)

## 思路

平面上两点 `(x1, y1)` 与 `(x2, y2)` 之间的最短移动时间为 `max(|x1-x2|, |y1-y2|)`：可以先沿对角线走，再沿一个轴走完剩余距离。按顺序累加相邻点的该值即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
