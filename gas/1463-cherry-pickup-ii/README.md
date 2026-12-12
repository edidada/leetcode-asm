# 1463. Cherry Pickup II（GAS 版）

[LeetCode](https://leetcode.com/problems/cherry-pickup-ii/)

## 思路

两个机器人从 `(0,0)` 与 `(0,cols-1)` 出发同时逐行下移，每步各自可以走 `-1/0/+1` 列。

`dp[c1][c2]` 表示当前行两个机器人分别在列 `c1`、`c2` 时的最大收益，逐行滚动更新：

```
dp'[c1][c2] = max(dp[c1+d1][c2+d2]) + grid[r][c1] + (c1 != c2 ? grid[r][c2] : 0)
```

`d1, d2 ∈ {-1, 0, 1}`，越界跳过；同一格只计一次。不可达状态用负大值表示。答案取最后一行的最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(rows × cols² × 9)
- 空间：O(cols²)

参数说明：`gridColSize` 在 `rdx`，列数为 `gridColSize[0]`。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
