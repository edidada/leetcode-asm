# 1838. Frequency of the Most Frequent Element

[LeetCode](https://leetcode.com/problems/frequency-of-the-most-frequent-element/)

## 思路

将数组升序排序。用滑动窗口 `[left, right]` 维护一个可以全部提升为 `nums[right]` 的区间，提升成本为 `nums[right] * 窗口长度 - 窗口和`。若成本超过 `k`，左边界右移；否则用窗口长度更新答案。窗口和用 64 位整数避免溢出。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
