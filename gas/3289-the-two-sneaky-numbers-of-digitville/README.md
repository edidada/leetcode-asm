# 3289. The Two Sneaky Numbers of Digitville（GAS 版）

[LeetCode](https://leetcode.com/problems/the-two-sneaky-numbers-of-digitville/)

## 思路

用计数数组统计每个数字出现的次数，出现两次的两个数字就是重复的数字，按数值从小到大收集到静态结果数组中。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（计数数组与静态结果数组）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
