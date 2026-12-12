# 907. Sum of Subarray Minimums（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-subarray-minimums/)

## 思路

单调递增栈存下标。遇到更小值（或结尾哨兵）时弹出栈顶 j，此时 j 是区间 `(left, i)` 内唯一最小值，贡献 `arr[j] * (j-left) * (i-j)` 个子数组，累加时对 1e9+7 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
