# 3091. Apply Operations to Make Sum of Array Greater Than or Equal to k（GAS 版）

[LeetCode](https://leetcode.com/problems/apply-operations-to-make-sum-of-array-greater-than-or-equal-to-k/)

## 思路

最优策略是先把唯一的元素增加到 `x`，再复制它。自增次数为 `x - 1`，复制次数为 `ceil(k / x) - 1`。由于 `k <= 10^5`，直接枚举 `x` 取最小值即可。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k)
- 空间：O(1)

