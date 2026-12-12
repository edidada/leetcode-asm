# 1552. Magnetic Force Between Two Balls（GAS 版）

[LeetCode](https://leetcode.com/problems/magnetic-force-between-two-balls/)

## 思路

答案具有单调性：最小磁力越小越容易放下 `m` 个球，因此二分最小磁力 `d`。

判定函数：排序后贪心放置，第一个球放在最左位置，之后遇到与上一个球距离不小于 `d` 的位置就放一个，最后看能否放满 `m` 个。

二分区间为 `[1, max(position) - min(position)]`，用"向上取整"的中点避免死循环。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + n log range)
- 空间：O(1)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
