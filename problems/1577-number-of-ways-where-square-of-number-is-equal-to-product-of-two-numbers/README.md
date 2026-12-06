# 1577. Number of Ways Where Square of Number Is Equal to Product of Two Numbers

[LeetCode](https://leetcode.com/problems/number-of-ways-where-square-of-number-is-equal-to-product-of-two-numbers/)

## 思路

分别处理两个方向：`nums1[i]^2 == nums2[j] * nums2[k]` 以及 `nums2[i]^2 ==
nums1[j] * nums1[k]`。把数组计数排序后，对每个平方目标用双指针统计乘积
等于目标的元素对（相同值用组合数去重）。因为两个数组长度都不超过 1000，
整体是 O(n1·n2) 级别。

## 复杂度

- 时间：O(n1·n2 + V)，V 为值域
- 空间：O(n1 + n2 + V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
