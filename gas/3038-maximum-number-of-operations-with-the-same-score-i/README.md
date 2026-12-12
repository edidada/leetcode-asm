# 3038. Maximum Number of Operations With the Same Score I（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-operations-with-the-same-score-i/)

## 思路

每次操作都删除数组最前面的两个元素，因此第一次操作的分数由 `nums[0] + nums[1]` 确定。之后依次检查 `nums[2] + nums[3]`、`nums[4] + nums[5]`……统计和等于该分数的连续数对个数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

