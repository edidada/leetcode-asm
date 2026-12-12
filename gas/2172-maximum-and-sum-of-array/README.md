# 2172. Maximum AND Sum of Array（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-and-sum-of-array/)

## 思路

槽位容量为 2，用三进制数表示每个槽位已放的数量，状态总数 `3^numSlots ≤ 3^9`。

按状态递增枚举（三进制加法只会让状态变大，天然拓扑序）：拆出三进制位，得到已放数量 `c`，把 `nums[c]` 放进任一未满槽位，转移 `dp[ns] = max(dp[ns], dp[s] + (nums[c] AND slot))`。

最后在所有已放数量恰为 `n` 的状态里取最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(3^k · k · k)
- 空间：O(3^k)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
