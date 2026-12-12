# 3724. Minimum Operations to Transform Array（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-transform-array/)

## 思路

先把每个 nums1[i] 改成 nums2[i]，这部分固定花 sum|nums1[i]-nums2[i]|。末尾那个元素要靠 append 造出来：选某个下标 i，把它的值先改成中间值 a 再分叉成 nums2[i] 和 nums2[n]，三项绝对值和的最小值就是三点极差 max-min，另外 append 本身算一步。枚举 i 取最小即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
