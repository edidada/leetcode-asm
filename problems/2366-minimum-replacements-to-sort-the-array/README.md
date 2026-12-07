# 2366. Minimum Replacements to Sort the Array

[LeetCode](https://leetcode.com/problems/minimum-replacements-to-sort-the-array/)

## 思路

从右向左处理。记右侧已经非递减时最左边的值为 `limit`（初始是最后一个元素）。

对于 `nums[i]`：

- 若 `nums[i] <= limit`，它本身已经满足要求，令 `limit = nums[i]`；
- 否则需要把它拆成若干份，每份都不超过 `limit`。为了让拆分后最左边的份尽可能大，应尽量均分，份数 `p = ceil(nums[i] / limit)`，代价为 `p - 1` 次替换，拆分后最左侧的份为 `nums[i] / p`，作为新的 `limit`。

由于每一步都保留尽可能大的上界，贪心得到的替换次数最少。答案可能很大，使用 64 位整数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
