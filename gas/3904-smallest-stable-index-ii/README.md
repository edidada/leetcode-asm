# 3904. Smallest Stable Index II（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-stable-index-ii/)

## 思路

与 I 完全相同的一遍预处理 + 一遍扫描：后缀最小值数组 + 前缀最大值，逐点比较不稳定度与 `k`，返回首个稳定下标。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
