# 1262. Greatest Sum Divisible by Three（GAS 版）

[LeetCode](https://leetcode.com/problems/greatest-sum-divisible-by-three/)

## 思路

经典的「模三 DP」：`dp[r]` 表示已选元素之和模 3 余 `r` 时的最大和，初值 `dp[0] = 0`，`dp[1] = dp[2] = -∞`。

遍历每个 `x`，先复制旧状态，再按 `x % 3` 把旧状态整体平移：

- `x % 3 == 0`：三态各自加上 `x`；
- `x % 3 == 1`：`dp[1] ← dp[0]+x`、`dp[2] ← dp[1]+x`、`dp[0] ← dp[2]+x`；
- `x % 3 == 2`：`dp[2] ← dp[0]+x`、`dp[0] ← dp[1]+x`、`dp[1] ← dp[2]+x`。

答案即 `dp[0]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
