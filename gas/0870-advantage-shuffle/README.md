# 870. Advantage Shuffle（GAS 版）

[LeetCode](https://leetcode.com/problems/advantage-shuffle/)

## 思路

把 nums1 升序排序、把 nums2 的下标按值排序。对 nums2 最大的未处理元素：如果 nums1 当前最大值能赢过它就用最大值，否则用 nums1 的最小值（反正赢不了，牺牲最小值）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
