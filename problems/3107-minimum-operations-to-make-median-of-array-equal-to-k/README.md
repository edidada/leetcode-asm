# 3107. Minimum Operations to Make Median of Array Equal to K

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-median-of-array-equal-to-k/)

## 思路

升序排序后中位数是 nums[n/2]。只能加减 1，代价就是绝对差之和：

- 中位数大于 k：把左半部分（含中位数）里大于 k 的都降到 k；
- 中位数小于 k：把右半部分（含中位数）里小于 k 的都升到 k；
- 相等就是 0。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
