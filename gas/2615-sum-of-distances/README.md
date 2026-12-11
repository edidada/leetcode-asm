# 2615. Sum of Distances（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-distances/)

## 思路

把每个下标按 `(nums[i], i)` 编码成 64 位键后排序，相同值的下标在数组中连续。对每个同值组，用组内下标前缀和计算每个位置的贡献：

- 左侧：`idx * leftCount - leftSum`
- 右侧：`rightSum - idx * rightCount`

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

