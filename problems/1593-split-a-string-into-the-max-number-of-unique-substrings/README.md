# 1593. Split a String Into the Max Number of Unique Substrings

[LeetCode](https://leetcode.com/problems/split-a-string-into-the-max-number-of-unique-substrings/)

## 思路

字符串长度不超过 16，直接回溯：从当前位置枚举切点，若该子串没出现过就加入集合、递归、回溯。

子串用"起止下标数组 + 逐字符比较"判重，避免动态分配。

## 复杂度

- 时间：O(2^n · n)
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
