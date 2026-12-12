# 3434. Maximum Frequency After Subarray Operation（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-frequency-after-subarray-operation/)

## 思路

目标值固定为 `k`。枚举源值 `v`，选择子数组并加上 `k - v`，就能把子数组里的 `v` 全部变成 `k`，同时子数组里原本的 `k` 会暂时失效。

对每个 `v`，在数组上跑 Kadane：遇到 `v` 记 `+1`，遇到 `k` 记 `-1`，其它记 `0`，得到 `count(v) - count(k)` 的最大子段和。答案就是 `count(k)` 加上这个最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(50 * n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
