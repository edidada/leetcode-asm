# 1458. Max Dot Product of Two Subsequences（GAS 版）

[LeetCode](https://leetcode.com/problems/max-dot-product-of-two-subsequences/)

## 思路

经典二维 DP：

```
dp[i][j] = max(dp[i-1][j], dp[i][j-1], max(dp[i-1][j-1], 0) + a[i] * b[j])
```

`max(dp[i-1][j-1], 0)` 表示既可以接上前面的子序列，也可以从当前这一对重新开始。越界状态视为负无穷。答案是 `dp[n1-1][n2-1]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n1 × n2)
- 空间：O(n1 × n2)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
