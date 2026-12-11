# 2952. Minimum Number of Coins to be Added（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-coins-to-be-added/)

## 思路

把硬币升序排序，维护当前已经能凑出的连续区间 `[1, coverage]`。若下一枚硬币不超过 `coverage + 1`，就把它加入并把区间扩展到 `coverage + coins[i]`；否则必须补一枚面值为 `coverage + 1` 的硬币，区间随之翻倍。直到覆盖 `target`。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

