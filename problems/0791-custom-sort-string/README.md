# 791. Custom Sort String

[LeetCode](https://leetcode.com/problems/custom-sort-string/)

## 思路

统计 `s` 的字母频次，然后按 `order` 的字符顺序尽量输出，最后把剩余字符按自然顺序追加，得到满足 `order` 相对顺序的排列。

## 复杂度

- 时间：O(|order| + |s|)
- 空间：O(1)

## 文件
