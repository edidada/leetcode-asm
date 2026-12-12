# 3595. Once Twice（GAS 版）

[LeetCode](https://leetcode.com/problems/once-twice/)

## 思路

用计数数组统计每个值出现的次数，再统计出现次数恰好为 1 和恰好为 2 的值的个数，结果写入静态数组 `[once, twice]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)，V 为值的范围
- 空间：O(V)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
