# 1140. Stone Game II（GAS 版）

[LeetCode](https://leetcode.com/problems/stone-game-ii/)

## 思路

`dp[i][m]`：轮到某人时，从第 `i` 堆开始、当前 `M = m`，他最终能拿到的最多石子数。

当前玩家可以拿 `x = 1..2m` 堆（不能超过剩余堆数），拿完后对手面对的是 `dp[i+x][max(m, x)]`，而剩余可拿总量是后缀和 `suf[i]`，所以：

`dp[i][m] = max( suf[i] - dp[i+x][max(m, x)] )`

边界：`i = n` 时没有石子可拿，值为 0。从后往前按 `i` 递减填表，答案是 `dp[0][1]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n³)（n ≤ 100）
- 空间：O(n²)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。