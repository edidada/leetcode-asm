# 1388. Pizza With 3n Slices（GAS 版）

[LeetCode](https://leetcode.com/problems/pizza-with-3n-slices/)

## 思路

`len = 3n`，你要取 `n = len/3` 片，且任意两次取的相邻（包括首尾相邻）。

环形不好直接 DP，于是拆成两个线性问题：

1. 只用 `slices[0..len-2]`，也就是禁止取最后一片；
2. 只用 `slices[1..len-1]`，也就是禁止取第一片。

任意合法方案必属于这两类之一（第一片和最后一片不能同时取），取两者较大值即可。

线性 DP：`dp[i][j]` 表示前 `i` 片里取 `j` 片且不相邻的最大和

\[ dp[i][j] = \max(dp[i-1][j],\ dp[i-2][j-1] + a_i) \]

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(len²/3)
- 空间：O(len²/3)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
