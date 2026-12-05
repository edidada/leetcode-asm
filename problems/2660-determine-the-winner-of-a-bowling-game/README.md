# 2660. Determine the Winner of a Bowling Game

[LeetCode](https://leetcode.com/problems/determine-the-winner-of-a-bowling-game/)

## 思路

分别计算两名玩家的总分：对第 `i` 球，如果第 `i-1` 球或第 `i-2` 球为 10，则当前球得分翻倍。最后比较总分，返回 1、2 或 0（平局）。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
