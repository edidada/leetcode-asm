# 1493. Longest Subarray of 1's After Deleting One Element（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-subarray-of-1s-after-deleting-one-element/)

## 思路

删除一个元素后，剩下的全 1 子数组等价于"原数组中最多含一个 0 的最长区间再去掉那个 0"。

滑动窗口维护区间内 0 的个数不超过 1，记录最长窗口长度 `maxlen`，答案为 `max(maxlen - 1, 0)`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
