# 2563. Count the Number of Fair Pairs

[LeetCode](https://leetcode.com/problems/count-the-number-of-fair-pairs/)

## 思路

先把数组排序（原地堆排序）。对任意阈值 `T`，用双指针可以在 O(n) 内统计满足 `nums[i] + nums[j] <= T` 的数对个数：`lo` 从 0 开始，`hi` 从 n-1 开始，若和不超过 `T`，则 `lo` 与 `lo+1..hi` 全部构成合法数对。

最终答案 = `count(<= upper) - count(<= lower - 1)`。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
