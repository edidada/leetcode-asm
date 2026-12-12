# 1792. Maximum Average Pass Ratio（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-average-pass-ratio/)

## 思路

每次把名额给"把 `p/t` 提升到 `(p+1)/(t+1)` 收益最大"的班级，收益可写成 `(t-p) / (t*(t+1))`。贪心成立（收益单调递减），这里用 `O(extra × n)` 扫描实现，数据规模小。全程整数存 `p`、`t`，只在比较与求平均时转双精度。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(extraStudents × n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
