# 1433. Check If a String Can Break Another String

[LeetCode](https://leetcode.com/problems/check-if-a-string-can-break-another-string/)

## 思路

对两个字符串做计数排序，得到各自排序后的字符序列。

`s1` 能打碎 `s2` 的充要条件是排序后逐位 `s1[i] >= s2[i]`。用前缀和表述更省事：对任意字符阈值 `t`，`s1` 中 `<= t` 的字符数量不超过 `s2` 中的对应数量。

两个方向各检查一次，任一成立即为 `true`。

## 复杂度

- 时间：O(n + 26)
- 空间：O(1)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
