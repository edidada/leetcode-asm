# 1287. Element Appearing More Than 25% In Sorted Array

[LeetCode](https://leetcode.com/problems/element-appearing-more-than-25-in-sorted-array/)

## 思路

数组已经有序，相同元素一定连续出现。顺序扫描并统计当前连续段的长度，
当长度大于 `arrSize / 4` 时，当前值就是答案。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
