# 1406. Stone Game III（GAS 版）

[LeetCode](https://leetcode.com/problems/stone-game-iii/)

## 思路

记 `dp[i]` 为「从第 `i` 堆开始，轮到当前玩家时，他能领先对手的分数」。

当前玩家可以拿 `k = 1..3` 堆，拿到 `sum(i..i+k-1)`，之后对手在 `i+k` 处能领先 `dp[i+k]`，于是

\[ dp[i] = \max_{k=1..3}\left(\text{sum}(i..i+k-1) - dp[i+k]\right) \]

`dp[n] = 0`，从后往前递推。最后 `dp[0] > 0` 为 Alice，`< 0` 为 Bob，等于 0 为平局。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
