# 2956. Find Common Elements Between Two Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/find-common-elements-between-two-arrays/)

## 思路

用两个布尔集合分别标记 `nums1` 和 `nums2` 中出现过的值。然后遍历 `nums1` 统计有多少个元素出现在 `nums2` 的集合中，再反向统计一次。结果写入静态数组并通过 `returnSize` 返回长度 2。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(nums1Size + nums2Size)
- 空间：O(值域)

