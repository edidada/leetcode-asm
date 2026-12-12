# 2121. Intervals Between Identical Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/intervals-between-identical-elements/)

## 思路

按值分组，组内下标天然升序。对组内第 `p` 个元素（下标 `idx`），左右两侧距离和可以拆成前缀和：

- 左侧：`p*idx - sumLeft`
- 右侧：`(total - sumLeft - idx) - (cnt-1-p)*idx`

分组用开放寻址哈希表（表长 2^18），每个槽存 `key` 与组号，组内用链表串下标。结果用 64 位累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
