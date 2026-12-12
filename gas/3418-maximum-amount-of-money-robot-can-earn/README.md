# 3418. Maximum Amount of Money Robot Can Earn（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-amount-of-money-robot-can-earn/)

## 思路

机器人最多可以消除 2 次负数。用 `dp[c][t]` 表示走到当前行第 `c` 列、已经
使用了 `t` 次消除机会时的最大收益：

```
dp[c][t] = max(上方, 左方)[t] + coins[r][c]
```

如果当前格是负数且 `t > 0`，还可以在这一格使用一次机会，让它变成 0：

```
dp[c][t] = max(dp[c][t], max(上方, 左方)[t-1])
```

按列原地滚动（`dp[c]` 更新前是上一行、`dp[c-1]` 是本行左侧），最后取终点
三者的最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
