# 2383. Minimum Hours of Training to Win a Competition（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-hours-of-training-to-win-a-competition/)

## 思路

能量每场都在减少，所以初始能量必须严格大于对手能量总和 `sumE`，训练小时数为 `max(0, sumE - initialEnergy + 1)`。

经验越打越多，顺序扫描：当前经验 `cur ≤ experience[i]` 时补到 `experience[i]+1`，把差值累加进答案，再正常加上 `experience[i]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
