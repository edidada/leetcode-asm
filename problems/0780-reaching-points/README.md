# 780. Reaching Points

[LeetCode](https://leetcode.com/problems/reaching-points/)

## 思路

从终点反向走：`(tx,ty)` 每步只能由较大的坐标减去较小的坐标还原。直接循环会超时，用取模一次跳到合法范围。若一侧已等于起点，检查另一侧差值能否被起点整除。

## 复杂度

- 时间：O(log max(tx,ty))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动
