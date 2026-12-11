# 2289. Steps to Make Array Non-decreasing（GAS 版）

[LeetCode](https://leetcode.com/problems/steps-to-make-array-non-decreasing/)

## 思路

每一步会删除所有满足 `nums[i-1] > nums[i]` 的元素，也就是删除下降关系右侧的
元素。用单调栈维护尚未被删除的下标，栈中元素的值严格递减。处理当前元素时，
不断弹出值不大于它的栈顶，并记录这些元素被删除所需的步数最大值 `cur`：

- 若弹出后栈为空，当前元素是新的最大值，永远不会被删除，`dp[i]=0`；
- 否则当前元素会在 `cur+1` 步后被删除。

答案是所有 `dp[i]` 的最大值。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

