# 1223. Dice Roll Simulation

[LeetCode](https://leetcode.com/problems/dice-roll-simulation/)

## 思路

状态取 `(当前面 f, f 已连续出现次数 k)`，`k` 上界 15（`rollMax[f] ≤ 15`）。

转移（丢一个新的骰子）：

- **换面**：`new[f][1] += total - sum_k dp[f][k]`，其中 `total` 是上一步所有状态之和；
- **同面**：若 `k+1 ≤ rollMax[f]`，`new[f][k+1] += dp[f][k]`。

每一步对 1e9+7 取模，最后把所有状态求和。

## 复杂度

- 时间：O(n · 6 · 15)
- 空间：O(6 · 15)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。