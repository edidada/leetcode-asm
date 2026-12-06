# 1968. Array With Elements Not Equal to Average of Neighbors

[LeetCode](https://leetcode.com/problems/array-with-elements-not-equal-to-average-of-neighbors/)

## 思路

把数组升序排序，然后交错排列：

- 偶数下标依次放较小半部分的元素；
- 奇数下标依次放较大半部分的元素。

即 `res[2k] = sorted[k]`，`res[2k+1] = sorted[(n+1)/2 + k]`。这样任意相邻三数中，中间元素要么严格大于两侧，要么严格小于两侧，不可能等于两侧平均值。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
