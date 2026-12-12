# 1438. Longest Continuous Subarray With Absolute Diff Less Than or Equal to Limit（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-continuous-subarray-with-absolute-diff-less-than-or-equal-to-limit/)

## 思路

滑动窗口 `[l, r]`，用两个单调队列分别维护窗口内最大值与最小值的下标：

- 最大值队列单调递减，队尾比 `nums[r]` 小就弹出；
- 最小值队列单调递增，队尾比 `nums[r]` 大就弹出。

当 `max - min > limit` 时右移 `l`，并把队头过期下标弹出，窗口始终合法。用 `r - l + 1` 更新答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
