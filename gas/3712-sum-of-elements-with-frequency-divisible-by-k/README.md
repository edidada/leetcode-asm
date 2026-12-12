# 3712. Sum of Elements With Frequency Divisible by K（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-elements-with-frequency-divisible-by-k/)

## 思路

先用计数数组统计每个值出现的次数。然后遍历所有可能的值，若其次数能被 `k` 整除，就把该值乘以次数累加到答案中。题目保证了元素值在 `1..100` 范围内。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（固定大小的计数数组）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
