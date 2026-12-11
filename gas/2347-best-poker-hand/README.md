# 2347. Best Poker Hand（GAS 版）

[LeetCode](https://leetcode.com/problems/best-poker-hand/)

## 思路

先检查五张牌的花色是否全部相同，是则返回 `Flush`。否则统计每个点数（1..13）的出现次数：最大值 ≥ 3 返回 `Three of a Kind`，存在次数为 2 的点数返回 `Pair`，否则返回 `High Card`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)（手牌固定 5 张）
- 空间：O(1)

