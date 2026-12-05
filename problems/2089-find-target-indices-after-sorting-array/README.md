# 2089. Find Target Indices After Sorting Array

[LeetCode](https://leetcode.com/problems/find-target-indices-after-sorting-array/)

## 思路

排序后，所有小于 `target` 的元素会排在前面，所有等于 `target` 的元素会连续排列。因此只需统计小于 `target` 的个数 `less` 和等于 `target` 的个数 `equal`，目标下标就是 `less` 到 `less + equal - 1`。

## 复杂度

- 时间：O(n)
- 空间：O(1)（不计返回值缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
