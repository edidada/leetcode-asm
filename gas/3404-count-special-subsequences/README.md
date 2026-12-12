# 3404. Count Special Subsequences（GAS 版）

[LeetCode](https://leetcode.com/problems/count-special-subsequences/)

## 思路

条件 nums[p]*nums[r] == nums[q]*nums[s] 可改写成 nums[p]/nums[q] == nums[s]/nums[r]。固定 r，先把所有满足 q=r-2、p<=q-2 的 (p,q) 的既约比值计数进哈希表（这里用 1001*1001 的直方图，值域只有 1000），再枚举 s>=r+2，把表中 nums[s]/nums[r] 的计数加入答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 log V)
- 空间：O(V^2)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
