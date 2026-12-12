# 3179. Find the N-th Value After K Seconds

[LeetCode](https://leetcode.com/problems/find-the-n-th-value-after-k-seconds/)

## 思路

每一秒都把数组替换成它的前缀和（模 1e9+7）。直接做 k 轮前缀和，每轮用滚动累加即可，两个数相加不超过 2e9，可以用 32 位有符号运算后减一次模。

## 复杂度

- 时间：O(nk)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
