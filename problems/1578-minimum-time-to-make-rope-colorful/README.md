# 1578. Minimum Time to Make Rope Colorful

[LeetCode](https://leetcode.com/problems/minimum-time-to-make-rope-colorful/)

## 思路

对每一段连续同色气球：只能保留一个，保留耗时最大的最划算，因此该段代价 = 段内耗时和 - 段内最大耗时。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
