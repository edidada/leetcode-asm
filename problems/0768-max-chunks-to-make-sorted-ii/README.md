# 768. Max Chunks To Make Sorted II

[LeetCode](https://leetcode.com/problems/max-chunks-to-make-sorted-ii/)

## 思路

预处理前缀最大值 `pmax` 和后缀最小值 `smin`（数组内可能有重复值，不能靠"排序后比对下标"）。若 `pmax[i] <= smin[i+1]`，说明 `i` 左侧不会混入右侧更小的元素，可以在此切分，答案加一。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。