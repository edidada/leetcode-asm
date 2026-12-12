# 2871. Split Array Into Maximum Number of Subarrays

[LeetCode](https://leetcode.com/problems/split-array-into-maximum-number-of-subarrays/)

## 思路

数组的分值定义是子数组的按位与。全部子数组分值之和的最小值就是整个数组的与（只有一个子数组时取到）。

要让子数组最多，就从左往右不断累加与：一旦当前与变成 0，就切出一段（0 不会再变小），并把累加器重置为全 1；末尾剩余的非零与只能并入上一段。若一次都没切，答案就是 1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
