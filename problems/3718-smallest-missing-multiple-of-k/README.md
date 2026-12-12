# 3718. Smallest Missing Multiple of K

[LeetCode](https://leetcode.com/problems/smallest-missing-multiple-of-k/)

## 思路

把 nums 里的数打上标记，然后从 k 开始按 k 的倍数往上找，第一个没被标记的就是答案。nums[i] <= 100，标记数组开到 100001 足够。

## 复杂度

- 时间：O(n + answer/k)
- 空间：O(max nums)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
