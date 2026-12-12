# 3769. Sort Integers by Binary Reflection（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-integers-by-binary-reflection/)

## 思路

对每个数逐位取二进制并逆序累加成反射值，再以 `(反射值, 原值)` 为键插入排序（`n <= 100`）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
