# 2366. Minimum Replacements to Sort the Array（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-replacements-to-sort-the-array/)

## 思路

从右向左处理。记右侧已经非递减时最左边的值为 `limit`（初始是最后一个元素）。

对于 `nums[i]`：

- 若 `nums[i] <= limit`，它本身已经满足要求，令 `limit = nums[i]`；
- 否则需要把它拆成若干份，每份都不超过 `limit`。为了让拆分后最左边的份尽可能大，应尽量均分，份数 `p = ceil(nums[i] / limit)`，代价为 `p - 1` 次替换，拆分后最左侧的份为 `nums[i] / p`，作为新的 `limit`。

由于每一步都保留尽可能大的上界，贪心得到的替换次数最少。答案可能很大，使用 64 位整数。

## GAS 要点

- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

