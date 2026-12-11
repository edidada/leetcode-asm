# 2660. Determine the Winner of a Bowling Game（GAS 版）

[LeetCode](https://leetcode.com/problems/determine-the-winner-of-a-bowling-game/)

## 思路

分别计算两名玩家的总分：对第 `i` 球，如果第 `i-1` 球或第 `i-2` 球为 10，则当前球得分翻倍。最后比较总分，返回 1、2 或 0（平局）。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

