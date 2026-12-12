# 1449. Form Largest Integer With Digits That Add up to Target（GAS 版）

[LeetCode](https://leetcode.com/problems/form-largest-integer-with-digits-that-add-up-to-target/)

## 思路

先做完全背包：`dp[t]` 表示花费恰好为 `t` 时能得到的最大位数，`dp[0] = 0`，其余初始为 `-1`（不可达）。

```
dp[t] = max(dp[t - cost[d]] + 1)   d = 1..9
```

`dp[target] < 0` 说明无解，返回 `"-1"`。

随后从高位到低位贪心：每一步尝试从 `9` 到 `1` 选数字 `d`，若 `dp[rem - cost[d]] == dp[rem] - 1` 就选它并继续，这样位数最多且数值最大。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(9 × target)
- 空间：O(target)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
