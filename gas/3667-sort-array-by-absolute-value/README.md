# 3667. Sort Array By Absolute Value（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-array-by-absolute-value/)

## 思路

复制到静态缓冲区后按绝对值做插入排序，绝对值相等时保持原相对顺序。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
