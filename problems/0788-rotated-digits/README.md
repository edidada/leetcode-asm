# 788. Rotated Digits

[LeetCode](https://leetcode.com/problems/rotated-digits/)

## 思路

对 `1..n` 的每个数按十进制拆位：只要含 `3/4/7` 立即无效；含 `2/5/6/9` 说明旋转后数值不同，计数加一。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件
