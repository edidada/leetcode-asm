# 3361. Shift Distance Between Two Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/shift-distance-between-two-strings/)

## 思路

每个字母既可以向前循环移动，也可以向后循环移动，代价分别由 `nextCost` 与 `previousCost` 给出。把两个代价数组重复两遍并做前缀和，就能 O(1) 求出任意两个字母之间向前或向后的总代价，逐位取较小值累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|s|)
- 空间：O(1)（26 个字母的前缀和）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
