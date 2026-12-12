# 1705. Maximum Number of Eaten Apples

[LeetCode](https://leetcode.com/problems/maximum-number-of-eaten-apples/)

## 思路

每天先收下当天长出的苹果（记录到"过期日"桶里），然后吃掉"最早过期"的那一个。用一个只向前移动的指针 `cur` 指向最早的非空过期日，过期日小于今天的桶直接清空，因此整体是线性时间。

## 复杂度

- 时间：O(n + maxDay)
- 空间：O(maxDay)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
