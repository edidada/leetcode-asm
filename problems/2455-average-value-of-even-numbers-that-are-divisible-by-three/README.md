# 2455. Average Value of Even Numbers That Are Divisible by Three

[LeetCode](https://leetcode.com/problems/average-value-of-even-numbers-that-are-divisible-by-three/)

## 思路

遍历数组，筛出既是偶数又能被 3 整除的元素并累加、计数，最后用总和除以个数得到整数平均值。没有满足条件的元素时返回 0。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
