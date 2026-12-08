# 3222. Find the Winning Player in Coin Game

[LeetCode](https://leetcode.com/problems/find-the-winning-player-in-coin-game/)

## 思路

每回合消耗 1 枚 75 分硬币和 4 枚 10 分硬币，直接模拟回合数。Alice 先手，因此回合数为奇数时 Alice 获胜，否则 Bob 获胜。

## 复杂度

- 时间：O(min(x, y/4))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
