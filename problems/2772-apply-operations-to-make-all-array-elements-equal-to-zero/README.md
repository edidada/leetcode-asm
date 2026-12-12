# 2772. Apply Operations to Make All Array Elements Equal to Zero

[LeetCode](https://leetcode.com/problems/apply-operations-to-make-all-array-elements-equal-to-zero/)

## 思路

从左到右处理：`sub` 表示当前元素已经被减掉的量（由右侧窗口的差分维护）。若 `nums[i] - sub < 0` 立刻失败；若大于 0，就必须从 `i` 起开一个长度为 `k` 的窗口，把 `d[i+k] -= v` 记进差分，让窗口结束后把这部分减量撤掉。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
