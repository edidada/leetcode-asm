# 3011. Find if Array Can Be Sorted

[LeetCode](https://leetcode.com/problems/find-if-array-can-be-sorted/)

## 思路

只有二进制中 `1` 的个数相同的元素才能交换。把数组按连续且 popcount 相同的元素分组，每组内部可以排成有序；只要前一组的最大值不超过后一组的最小值，整个数组就能排好序。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
