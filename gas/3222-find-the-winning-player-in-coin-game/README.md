# 3222. Find the Winning Player in Coin Game（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-winning-player-in-coin-game/)

## 思路

每回合消耗 1 枚 75 分硬币和 4 枚 10 分硬币，直接模拟回合数。Alice 先手，因此回合数为奇数时 Alice 获胜，否则 Bob 获胜。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(min(x, y/4))
- 空间：O(1)

