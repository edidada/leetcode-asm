# 1014. Best Sightseeing Pair（GAS 版）

[LeetCode](https://leetcode.com/problems/best-sightseeing-pair/)

## 思路

得分 `values[i] + values[j] + i - j` 可以拆成 `(values[i] + i) + (values[j] - j)`。从左往右扫，用变量维护左侧最大的 `values[i] + i`，对每个 j 计算一次并更新答案，再用 `values[j] + j` 更新这个最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。