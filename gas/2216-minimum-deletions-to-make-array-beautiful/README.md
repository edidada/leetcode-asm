# 2216. Minimum Deletions to Make Array Beautiful（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-deletions-to-make-array-beautiful/)

## 思路

从左往右贪心配对：若当前这对元素相等，就删除前一个（跳过它），答案加一；
否则两个一起保留，前进两格。扫描结束后，保留下来的元素个数必须为偶数，
若为奇数就再删一个。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

