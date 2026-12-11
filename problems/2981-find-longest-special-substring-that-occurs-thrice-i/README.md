# 2981. Find Longest Special Substring That Occurs Thrice I

[LeetCode](https://leetcode.com/problems/find-longest-special-substring-that-occurs-thrice-i/)

## 思路

枚举长度 L（从 n 递减）和起点 i：先确认 s[i..i+L-1] 全部是同一字符（special），再在整串里扫描统计它出现的次数。次数达到 3 就返回 L；全部枚举完都没找到返回 -1。

数据规模小，O(n^3) 足够。

## 复杂度

- 时间：O(n^3)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
