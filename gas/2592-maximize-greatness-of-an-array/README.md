# 2592. Maximize Greatness of an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-greatness-of-an-array/)

## 思路

重排 `nums` 得到 `perm`，greatness 是满足 `perm[i] < nums[i]` 的位置个数。排序后用双指针贪心匹配：

- `i` 指向当前需要被“超过”的位置；
- `j` 向后寻找第一个严格大于 `nums[i]` 的元素，找到就匹配并让 `i` 前进；
- 匹配数量就是最大 greatness。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

