# 2874. Maximum Value of an Ordered Triplet II（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-value-of-an-ordered-triplet-ii/)

## 思路

固定 `j` 时，`nums[i]` 取 `j` 之前的前缀最大值最优。维护：

- `max_i`：`nums[0..j-1]` 的最大值
- `max_diff`：所有 `max_i - nums[j]` 的最大值

枚举 `j`，先用 `max_diff * nums[j+1]` 更新答案，再把 `nums[j]` 并入前缀最大值。所有运算使用 64 位。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

