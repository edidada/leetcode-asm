# 1770. Maximum Score from Performing Multiplication Operations

[LeetCode](https://leetcode.com/problems/maximum-score-from-performing-multiplication-operations/)

## 思路

区间 DP。执行 `i` 次操作后，如果从左侧取了 `j` 个数，那么从右侧取了 `i - j` 个数。
一维数组 `dp[j]` 表示该状态的最大得分：

```
dp[j] = max(dp[j]   + m[i-1] * nums[n-1-(i-j)],   // 本次取右端
            dp[j-1] + m[i-1] * nums[j-1])        // 本次取左端
```

按 `i` 递增、`j` 递减更新，保证使用上一轮的状态。答案为所有 `dp[j]` 的最大值。

## 复杂度

- 时间：O(m^2)
- 空间：O(m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
