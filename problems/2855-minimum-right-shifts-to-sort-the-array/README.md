# 2855. Minimum Right Shifts to Sort the Array

[LeetCode](https://leetcode.com/problems/minimum-right-shifts-to-sort-the-array/)

## 思路

右移只能把后缀搬到前面，所以数组必须本来就「循环有序」：即从左到右恰有一个 `nums[i] > nums[i+1]`。

统计下降点个数：0 个说明已排好序返回 0；多于 1 个返回 −1；恰好 1 个时，需要把下降点之后的部分搬到前面，次数为 `n - 1 - 下降点下标`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
