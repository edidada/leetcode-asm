# 3283. Maximum Number of Moves to Kill All Pawns（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-moves-to-kill-all-pawns/)

## 思路

棋盘 50x50。先以起点和每个兵为源做 8 方向 BFS，得到两两之间的骑士最短距离。
然后用位掩码 DP：`dp[mask][cur]` 表示已经吃掉的兵集合为 mask、当前位置为 cur 时
剩余游戏的总步数。已吃兵数为偶数时轮到 Alice（取最大值），奇数时轮到 Bob
（取最小值）。答案为 `dp[0][0]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * 50^2 + 2^n * n^2)
- 空间：O(2^n * n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
