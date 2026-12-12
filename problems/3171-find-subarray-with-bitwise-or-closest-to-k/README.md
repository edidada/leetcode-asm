# 3171. Find Subarray With Bitwise OR Closest to K

[LeetCode](https://leetcode.com/problems/find-subarray-with-bitwise-or-closest-to-k/)

## 思路

以每个右端点 r 为结尾的子数组按位或只有不超过 31 种不同取值，且随左端点左移单调不减。维护这些去重后的 OR 值列表（与 nums[r] 逐个 OR 后相邻去重即可保持单调），每次更新答案 |or - k|。

## 复杂度

- 时间：O(31n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
