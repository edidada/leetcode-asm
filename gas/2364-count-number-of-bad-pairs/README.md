# 2364. Count Number of Bad Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/count-number-of-bad-pairs/)

## 思路

好数对满足 `nums[j] - nums[i] == j - i`，移项得 `nums[i] - i == nums[j] - j`。

于是问题转化为：统计差值 `nums[i] - i` 相同的有序下标对。用哈希表记录每个差值此前出现的次数，遍历时把该次数累加为“好数对”数量，最后用总对数 `n * (n - 1) / 2` 减去好数对数量即可。

哈希表采用开放寻址；值域较大，因此保存 64 位键，计数为 0 表示空槽。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

