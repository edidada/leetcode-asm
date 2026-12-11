# 2178. Maximum Split of Positive Even Integers

[LeetCode](https://leetcode.com/problems/maximum-split-of-positive-even-integers/)

## 思路

要数量最多就尽量用小的偶数：依次取 `2,4,6,…`。只要「剩余 − 当前值 > 当前值」就继续取，否则把剩余整体作为最后一项（保证互不相同且都是偶数）。

`finalSum` 为奇数时无解，返回空数组。

## 复杂度

- 时间：O(√n)
- 空间：O(√n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
