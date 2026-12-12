# 3347. Maximum Frequency of an Element After Performing Operations II（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-frequency-of-an-element-after-performing-operations-ii/)

## 思路

与 3346 使用同样的公式：固定目标值 `v` 时，频率为 `cnt[v] + min(区间 [v-k, v+k] 内其他元素数, numOperations)`。

本题 `nums[i]` 和 `k` 可达 `1e9`，无法枚值域。可以证明最优目标值只需在 `nums[i]-k`、`nums[i]`、`nums[i]+k` 中枚举。排序后用二分查找统计 `[v-k, v+k]` 与 `v` 的出现次数，候选值和边界用 64 位计算。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
