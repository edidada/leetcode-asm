# 3274. Check if Two Chessboard Squares Have the Same Color

[LeetCode](https://leetcode.com/problems/check-if-two-chessboard-squares-have-the-same-color/)

## 思路

坐标为 `"<列字母><行数字>"`。棋盘颜色只取决于 `(列下标 + 行下标)` 的奇偶性，
因此两个格子同色等价于两个奇偶值相等。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
