# 4056. Number of Intersecting Interval Pairs I（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-intersecting-interval-pairs-i/)

## 思路

闭区间 `[s1,e1]` 与 `[s2,e2]` 相交的充要条件是 `s1 <= e2 且 s2 <= e1`，直接枚举所有点对统计。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
