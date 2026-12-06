# 1966. Binary Searchable Numbers in an Unsorted Array

[LeetCode](https://leetcode.com/problems/binary-searchable-numbers-in-an-unsorted-array/)

## 思路

一个元素能被二分查找命中，当且仅当它左侧所有元素都不大于它、右侧所有元素都不小于它。否则二分可能把目标排除在区间之外。

因此：

1. 从右向左预处理后缀最小值 `sufMin[i]`；
2. 从左向右扫描，维护前缀最大值 `preMax`；
3. 若 `preMax <= nums[i] <= sufMin[i]`，则该元素可被命中，计数加一。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
