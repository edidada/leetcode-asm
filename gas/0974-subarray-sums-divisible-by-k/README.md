# 974. Subarray Sums Divisible by K（GAS 版）

[LeetCode](https://leetcode.com/problems/subarray-sums-divisible-by-k/)

## 思路

用前缀和对 k 取模（负数加 k 归一化到 `[0, k)`）：每到一个位置，就把同余前缀的历史数量累加到答案，再把当前余数计数加一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + k)
- 空间：O(k)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
