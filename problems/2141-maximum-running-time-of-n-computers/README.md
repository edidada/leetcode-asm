# 2141. Maximum Running Time of N Computers

[LeetCode](https://leetcode.com/problems/maximum-running-time-of-n-computers/)

## 思路

二分答案 `t`（同时运行分钟数）。给定 `t` 时，每块电池最多贡献 `min(b_i, t)`，总可用时长为求和；只要 `Σ min(b_i, t) ≥ n*t` 就可行。

上界取 `Σ b_i / n`，用 64 位计算。

## 复杂度

- 时间：O(m log(Σb/n))
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
