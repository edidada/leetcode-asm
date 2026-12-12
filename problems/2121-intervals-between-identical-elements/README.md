# 2121. Intervals Between Identical Elements

[LeetCode](https://leetcode.com/problems/intervals-between-identical-elements/)

## 思路

按值分组，组内下标天然升序。对组内第 `p` 个元素（下标 `idx`），左右两侧距离和可以拆成前缀和：

- 左侧：`p*idx - sumLeft`
- 右侧：`(total - sumLeft - idx) - (cnt-1-p)*idx`

分组用开放寻址哈希表（表长 2^18），每个槽存 `key` 与组号，组内用链表串下标。结果用 64 位累加。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
