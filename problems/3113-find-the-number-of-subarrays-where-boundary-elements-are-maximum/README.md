# 3113. Find the Number of Subarrays Where Boundary Elements Are Maximum

[LeetCode](https://leetcode.com/problems/find-the-number-of-subarrays-where-boundary-elements-are-maximum/)

## 思路

单调栈。栈里只保留在当前位置仍可能成为某个子数组最大值且等于首尾的元素值，以及该值连续出现的计数。扫描到 x 时弹出所有比 x 小的值；若栈顶等于 x，则计数加一（x 延续同一段），答案加上计数；否则压入 (x,1)，答案加一。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
