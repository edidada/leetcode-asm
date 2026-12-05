# 2347. Best Poker Hand

[LeetCode](https://leetcode.com/problems/best-poker-hand/)

## 思路

先检查五张牌的花色是否全部相同，是则返回 `Flush`。否则统计每个点数（1..13）的出现次数：最大值 ≥ 3 返回 `Three of a Kind`，存在次数为 2 的点数返回 `Pair`，否则返回 `High Card`。

## 复杂度

- 时间：O(1)（手牌固定 5 张）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
