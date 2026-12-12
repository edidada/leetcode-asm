# 1223. Dice Roll Simulation（GAS 版）

[LeetCode](https://leetcode.com/problems/dice-roll-simulation/)

## 思路

状态取 `(当前面 f, f 已连续出现次数 k)`，`k` 上界 15（`rollMax[f] ≤ 15`）。

转移（丢一个新的骰子）：

- **换面**：`new[f][1] += total - sum_k dp[f][k]`，其中 `total` 是上一步所有状态之和；
- **同面**：若 `k+1 ≤ rollMax[f]`，`new[f][k+1] += dp[f][k]`。

每一步对 1e9+7 取模，最后把所有状态求和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · 6 · 15)
- 空间：O(6 · 15)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。