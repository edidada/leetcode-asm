# 349. Intersection of Two Arrays

[LeetCode](https://leetcode.com/problems/intersection-of-two-arrays/)

## 思路

用标记数组记录 nums1 的值，再扫描 nums2 去重收集交集。

## 复杂度

- 时间：O(n+m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
