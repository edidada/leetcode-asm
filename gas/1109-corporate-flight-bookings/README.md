# 1109. Corporate Flight Bookings（GAS 版）

[LeetCode](https://leetcode.com/problems/corporate-flight-bookings/)

## 思路

每条预订 `[first, last, seats]` 相当于给航班区间 `[first-1, last-1]` 整体加上 `seats`。

用差分数组：`diff[first-1] += seats`、`diff[last] -= seats`（`last` 可能等于 `n`，所以数组开 `n+1`），最后做一次前缀和就是每个航班的总预订数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。