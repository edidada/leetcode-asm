# 2956. Find Common Elements Between Two Arrays

[LeetCode](https://leetcode.com/problems/find-common-elements-between-two-arrays/)

## 思路

用两个布尔集合分别标记 `nums1` 和 `nums2` 中出现过的值。然后遍历 `nums1` 统计有多少个元素出现在 `nums2` 的集合中，再反向统计一次。结果写入静态数组并通过 `returnSize` 返回长度 2。

## 复杂度

- 时间：O(nums1Size + nums2Size)
- 空间：O(值域)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
