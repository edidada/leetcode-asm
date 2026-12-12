# 3346. Maximum Frequency of an Element After Performing Operations I（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-frequency-of-an-element-after-performing-operations-i/)

## 思路

一次操作可以把一个下标加上 `[-k, k]` 中的任意整数，且每个下标最多操作一次。固定目标值 `v` 后，能变成 `v` 的元素必须落在 `[v-k, v+k]` 内，本来等于 `v` 的元素不需要操作。于是频率为 `cnt[v] + min(区间内其他元素数, numOperations)`。

最优目标值只需在 `nums[i]-k`、`nums[i]`、`nums[i]+k` 中枚举。排序后用二分统计区间元素个数与 `cnt[v]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
