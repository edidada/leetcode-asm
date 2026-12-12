# 3678. Smallest Absent Positive Greater Than Average（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-absent-positive-greater-than-average/)

## 思路

从小到大枚举正整数，跳过数组中已有的值，用 cand*n > sum 做精确的“大于平均值”判断。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
