# 1502. Can Make Arithmetic Progression From Sequence

[LeetCode](https://leetcode.com/problems/can-make-arithmetic-progression-from-sequence/)

## 思路

把数组复制一份并排序。排序后若任意相邻元素的差值都相同，则这些元素可以
通过重新排列构成等差数列。

## 复杂度

- 时间：O(n^2)（插入排序）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
