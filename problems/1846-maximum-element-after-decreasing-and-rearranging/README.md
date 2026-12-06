# 1846. Maximum Element After Decreasing and Rearranging

[LeetCode](https://leetcode.com/problems/maximum-element-after-decreasing-and-rearranging/)

## 思路

升序排序后，第一个元素必须变成 1。为了让后面的元素尽可能大，每个元素取 `min(arr[i], 前一个元素 + 1)`。这样既满足相邻差不超过 1，又满足元素不超过原值。最后一个位置的值即为最大可能值。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
