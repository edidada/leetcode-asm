# 673. Number of Longest Increasing Subsequence

[LeetCode](https://leetcode.com/problems/number-of-longest-increasing-subsequence/)

## 思路

经典 O(n^2) LIS 计数。`len[i]` 表示以 i 结尾的最长上升子序列长度，`cnt[i]` 表示达到该长度的方案数，初始都为 1。对每个 i 扫描 j < i：

- `nums[j] < nums[i]` 且 `len[j] + 1 > len[i]`：替换长度，`cnt[i] = cnt[j]`
- `len[j] + 1 == len[i]`：`cnt[i] += cnt[j]`

最后取 `len` 的最大值，把对应位置的 `cnt` 求和。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。