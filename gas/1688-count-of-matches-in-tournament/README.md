# 1688. Count of Matches in Tournament（GAS 版）

[LeetCode](https://leetcode.com/problems/count-of-matches-in-tournament/)

## 思路

每场比赛淘汰一支队伍，n 支队伍决出冠军共需 n-1 场。

## GAS 要点

- 答案直接是一条 lea 指令。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
