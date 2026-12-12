# 3718. Smallest Missing Multiple of K（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-missing-multiple-of-k/)

## 思路

把 nums 里的数打上标记，然后从 k 开始按 k 的倍数往上找，第一个没被标记的就是答案。nums[i] <= 100，标记数组开到 100001 足够。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + answer/k)
- 空间：O(max nums)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
