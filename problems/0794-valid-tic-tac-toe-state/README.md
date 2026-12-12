# 794. Valid Tic-Tac-Toe State

[LeetCode](https://leetcode.com/problems/valid-tic-tac-toe-state/)

## 思路

先统计 X 与 O 的数量：必须满足 `X == O` 或 `X == O+1`。再判断 8 条线：X 赢则要求 X 比 O 多 1 且 O 未赢；O 赢则要求数量相等且 X 未赢。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
