# 1812. Determine Color of a Chessboard Square

[LeetCode](https://leetcode.com/problems/determine-color-of-a-chessboard-square/)

## 思路

国际象棋棋盘颜色按行列交替。把列字母映射为 `0..7`，行数字映射为 `0..7`，
坐标 `a1` 对应 `(0, 0)` 是黑格。两坐标之和为奇数即为白格。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
