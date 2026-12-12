# 3728. Stable Subarrays With Equal Boundary and Interior Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/stable-subarrays-with-equal-boundary-and-interior-sum/)

## 思路

用前缀和 P（P[i] = 前 i 个之和），条件 nums[l] = nums[r] = P[r] - P[l+1] 且 r-l >= 2。扫描右端点 r，每个 r 只要把 l = r-2 这一个新的左端点按 (nums[l], P[l+1]) 压进哈希表，再查 (nums[r], P[r]-nums[r]) 出现次数累加即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
