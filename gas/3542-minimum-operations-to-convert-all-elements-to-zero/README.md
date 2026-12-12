# 3542. Minimum Operations to Convert All Elements to Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-convert-all-elements-to-zero/)

## 思路

统计“比前一个元素严格更大”的次数（首个元素与 0 比较），每次这样的上升恰好多需要一次操作。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
