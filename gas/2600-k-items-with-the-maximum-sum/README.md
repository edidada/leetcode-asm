# 2600. K Items With the Maximum Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/k-items-with-the-maximum-sum/)

## 思路

为使和最大，应尽可能多地选取 1，不足时再选取 0，最后才选取 -1。先取 `min(k, numOnes)` 个 1；若还有剩余，被 0 消耗的部分不改变和；再剩余的每个 -1 使和减一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

