# 3186. Maximum Total Damage With Spell Casting（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-total-damage-with-spell-casting/)

## 思路

先排序并按相同伤害值分组。选择伤害值 x 后，x-2 到 x+2 的组都不能再选，因此 DP 转移为：

`dp[i] = max(dp[i-1], 组 i 的总伤害 + 满足值 <= x-3 的最大 dp)`

用双指针维护可选的较早组，复杂度为 O(n log n)。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

