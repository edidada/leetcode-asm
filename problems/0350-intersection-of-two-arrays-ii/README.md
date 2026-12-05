# 350. Intersection of Two Arrays II

[LeetCode](https://leetcode.com/problems/intersection-of-two-arrays-ii/)

## 思路

统计 nums1 中每个值的出现次数，再扫描 nums2 依次消耗。

## 复杂度

- 时间：O(n+m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
