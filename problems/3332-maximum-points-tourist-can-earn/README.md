# 3332. Maximum Points Tourist Can Earn

[LeetCode](https://leetcode.com/problems/maximum-points-tourist-can-earn/)

## 思路

按天做 DP。`dp[j]` 表示当天结束时在城市 `j` 的最大得分。

新的一天里，城市 `j` 的得分有两种来源：

- 停留在 `j`：`dp[j] + stayScore[i][j]`；
- 从其它城市 `h` 移动过来：`dp[h] + travelScore[h][j]`。

枚举 `j` 和 `h` 取最大值并滚动更新。初始时所有城市得分都为 0，
最后取第 `k` 天所有城市的最大值。

## 复杂度

- 时间：O(k · n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
