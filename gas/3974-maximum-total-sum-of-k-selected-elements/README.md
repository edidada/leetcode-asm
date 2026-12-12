# 3974. Maximum Total Sum of K Selected Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-total-sum-of-k-selected-elements/)

## 思路

系数 `mul - i` 随处理顺序递减，而元素系数总不小于 1，所以先选出 k 个最大元素，再按从大到小的顺序与系数配对相乘（系数小于 1 时退回 1），即得最大总和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
