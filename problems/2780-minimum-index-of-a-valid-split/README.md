# 2780. Minimum Index of a Valid Split

[LeetCode](https://leetcode.com/problems/minimum-index-of-a-valid-split/)

## 思路

划分后两段的支配元素必然与原数组的主导元素相同。

先用摩尔投票求出候选主导元素并统计其总出现次数，再从左往右做前缀计数 `c`：当 `2c > i+1` 且 `2(total-c) > n-i-1` 时，当前下标就是合法切分点，取最小者。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
