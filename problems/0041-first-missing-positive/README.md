# 41. First Missing Positive

[LeetCode](https://leetcode.com/problems/first-missing-positive/)

## 思路

把每个 1..n 范围内的值交换到它该在的位置 nums[value-1]，再从头扫第一个位置不正确的下标。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
