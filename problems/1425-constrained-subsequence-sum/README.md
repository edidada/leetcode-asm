# 1425. Constrained Subsequence Sum

[LeetCode](https://leetcode.com/problems/constrained-subsequence-sum/)

## 思路

设 `best[i]` 为以 `i` 结尾的约束子序列最大和：

```
best[i] = nums[i] + max(0, max(best[j]))   (i-k <= j < i)
```

用单调队列维护窗口内 `best` 的递减序列：队头过期（下标 `< i-k`）就弹出，队尾比当前值小就弹出，这样 `O(1)` 取窗口最大值。答案取所有 `best[i]` 的最大值。

## 复杂度

- 时间：O(n)
- 空间：O(n)

参数说明：`numsSize` 在 `esi`，`k` 在 `edx`。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
