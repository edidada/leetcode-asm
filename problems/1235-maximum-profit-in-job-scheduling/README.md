# 1235. Maximum Profit in Job Scheduling

[LeetCode](https://leetcode.com/problems/maximum-profit-in-job-scheduling/)

## 思路

把每个工作打包成四元组 `[start, end, profit, dp]`，按 `end` 升序排序（相互兼容的工作在时间轴上必然按结束时间排列）。

然后线性 DP：

`dp[i] = max(dp[i-1], profit[i] + dp[j])`

其中 `j` 是满足 `end[j] <= start[i]` 的最大下标，用二分查找定位。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
