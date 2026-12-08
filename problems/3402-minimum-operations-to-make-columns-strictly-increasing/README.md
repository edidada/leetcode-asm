# 3402. Minimum Operations to Make Columns Strictly Increasing

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-columns-strictly-increasing/)

## 思路

每一列互相独立。对一列从上往下扫描，维护上一行最终的值 `prev`：

- 若 `grid[r][c] > prev`，无需操作，令 `prev = grid[r][c]`；
- 否则把它增加到 `prev + 1`，代价 `prev + 1 - grid[r][c]`，并更新 `prev`。

所有列的代价累加即为答案。

## 复杂度

- 时间：O(m·n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
