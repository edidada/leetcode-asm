# 3603. Minimum Cost Path with Alternating Directions II（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cost-path-with-alternating-directions-ii/)

## 思路

只能向右或向下移动，且时间步奇偶交替：奇数秒移动、偶数秒等待。

进入格子 `(i, j)` 的花费是 `(i+1)*(j+1)`，等待花费是 `waitCost[i][j]`。起点 `(0,0)` 进入后可以直接移动，因此起点的等待花费视为 0。

设 `dp[i][j]` 为到达 `(i,j)` 的最小总花费：

```
dp[0][0] = 1
dp[i][j] = entry(i,j) + min(
    dp[i-1][j] + wait'(i-1,j),
    dp[i][j-1] + wait'(i,j-1)
)
```

其中 `wait'(0,0) = 0`，其余等价于 `waitCost`。按行优先填表，答案即 `dp[m-1][n-1]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(m·n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
