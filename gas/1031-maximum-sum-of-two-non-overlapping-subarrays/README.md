# 1031. Maximum Sum of Two Non-Overlapping Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-sum-of-two-non-overlapping-subarrays/)

## 思路

先做前缀和，再用左右两个方向的最大窗口数组：

- `preL[i]`：`[0..i]` 内长度为 `firstLen` 的窗口最大和；`sufM[i]`：`[i..n)` 内长度为 `secondLen` 的窗口最大和。
- 枚举分割点 `i`，候选值为 `preL[i] + sufM[i+1]`；把两个窗口的长度对调再做一遍，取全局最大。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。