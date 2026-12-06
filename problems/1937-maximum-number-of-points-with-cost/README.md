# 1937. Maximum Number of Points with Cost

[LeetCode](https://leetcode.com/problems/maximum-number-of-points-with-cost/)

## 思路

设 `dp[j]` 为处理到上一行、最后一列选在 `j` 时的最大得分。移动到当前行第 `j` 列需要减去列距离：

```
left[j]  = max(dp[k] - (j - k))  (k <= j)
right[j] = max(dp[k] - (k - j))  (k >= j)
```

从左到右扫描时维护 `best = max(best - 1, dp[j])`，从右到左同理。当前行结果即 `points[i][j] + max(left[j], right[j])`。得分可能达到 `1e10`，因此使用 64 位数组。

## 复杂度

- 时间：O(m·n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
