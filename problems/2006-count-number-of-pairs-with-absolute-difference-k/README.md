# 2006. Count Number of Pairs With Absolute Difference K

[LeetCode](https://leetcode.com/problems/count-number-of-pairs-with-absolute-difference-k/)

## 思路

枚举所有满足 `i < j` 的下标对，计算两个元素的差的绝对值，若等于 `k` 则答案加一。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
