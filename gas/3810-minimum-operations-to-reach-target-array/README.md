# 3810. Minimum Operations to Reach Target Array（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-reach-target-array/)

## 思路

一次操作只针对某个值 `x`，所以答案等于 `nums[i] != target[i]` 位置上 `nums[i]` 的不同取值个数；收集后排序并数不同块。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
