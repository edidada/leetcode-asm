# 1277. Count Square Submatrices with All Ones（GAS 版）

[LeetCode](https://leetcode.com/problems/count-square-submatrices-with-all-ones/)

## 思路

经典最大正方形 DP：`dp[i][j]` 表示以 `(i,j)` 为右下角的全 1 正方形最大边长。

```
matrix[i][j] == 1: dp[i][j] = 1 + min(dp[i-1][j], dp[i][j-1], dp[i-1][j-1])
matrix[i][j] == 0: dp[i][j] = 0
```

以 `(i,j)` 为右下角的全 1 正方形恰好有 `dp[i][j]` 个（边长 1 到 dp），因此把 dp 值累加就是答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn)
- 空间：O(mn)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
