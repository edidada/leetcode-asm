# 2904. Shortest and Lexicographically Smallest Beautiful String

[LeetCode](https://leetcode.com/problems/shortest-and-lexicographically-smallest-beautiful-string/)

## 思路

枚举左端点，向右累加 1 的个数：恰好达到 k 时得到一个候选子串（再多就不必看了），长度更短就替换；长度相同则逐字符比较字典序，取更小者。

最长只需输出 100 个字符，直接拷进静态缓冲区并补 `\0`；没有候选时返回空串。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
