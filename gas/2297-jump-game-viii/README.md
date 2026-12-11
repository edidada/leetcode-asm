# 2297. Jump Game VIII（GAS 版）

[LeetCode](https://leetcode.com/problems/jump-game-viii/)

## 思路

`dp[i]` 表示从下标 0 跳到下标 i 的最小花费，`dp[0]=0`。从每个位置 i 能跳到的
位置由右侧第一个不小于它的元素和第一个小于它的元素决定。用两个单调栈维护所有
仍可能跳入当前位置的下标：

- 大栈：当 `nums[i] >= nums[top]` 时弹出并更新 `dp[i] = min(dp[i], dp[top]+costs[i])`；
- 小栈：当 `nums[i] < nums[top]` 时弹出并做同样的更新。

最后答案为 `dp[n-1]`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

