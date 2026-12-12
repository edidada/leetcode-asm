# 3402. Minimum Operations to Make Columns Strictly Increasing（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-columns-strictly-increasing/)

## 思路

每一列互相独立。对一列从上往下扫描，维护上一行最终的值 `prev`：

- 若 `grid[r][c] > prev`，无需操作，令 `prev = grid[r][c]`；
- 否则把它增加到 `prev + 1`，代价 `prev + 1 - grid[r][c]`，并更新 `prev`。

所有列的代价累加即为答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
