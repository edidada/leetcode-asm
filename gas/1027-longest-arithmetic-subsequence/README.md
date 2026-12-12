# 1027. Longest Arithmetic Subsequence（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-arithmetic-subsequence/)

## 思路

`dp[i][d]` 表示以 `i` 结尾、公差为 `d` 的最长等差子序列长度。对每个 `i` 枚举 `j < i`，公差 `d = nums[i] - nums[j]`，则 `dp[i][d] = dp[j][d] + 1`（`dp[j][d]` 为 0 时按单元素长度 1 处理）。公差范围只有 `[-500, 500]`，平移后直接当数组下标，避开哈希表。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n × 1001)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。