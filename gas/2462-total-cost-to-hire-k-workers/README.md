# 2462. Total Cost to Hire K Workers（GAS 版）

[LeetCode](https://leetcode.com/problems/total-cost-to-hire-k-workers/)

## 思路

把候选区间分成左右两部分，各自维护一个数组实现的小根堆。每一轮比较两个堆顶，
取出较小者累加代价，再从同侧尚未分配的元素中补充一个候选。堆大小不超过
`candidates`，总复杂度为 O((n + k) log candidates)。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + k) log candidates)
- 空间：O(n)

