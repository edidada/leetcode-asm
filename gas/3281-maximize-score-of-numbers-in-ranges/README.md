# 3281. Maximize Score of Numbers in Ranges（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-score-of-numbers-in-ranges/)

## 思路

答案是最小相邻差的最大值，具有单调性，可以二分。将 `start` 升序排序后，
对候选间距 g 贪心构造：`x0 = start[0]`，`xi = max(x_{i-1}+g, start[i])`，
若某个 `xi > start[i] + d` 则 g 不可行。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + n log V)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
