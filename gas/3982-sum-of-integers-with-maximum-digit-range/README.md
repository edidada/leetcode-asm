# 3982. Sum of Integers with Maximum Digit Range（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-integers-with-maximum-digit-range/)

## 思路

辅助函数拆位求每个数的「最大数字减最小数字」，第一遍记录全局最大值，第二遍把所有等于最大值的数累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
