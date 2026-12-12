# 3927. Minimize Array Sum Using Divisible Replacements

[LeetCode](https://leetcode.com/problems/minimize-array-sum-using-divisible-replacements/)

## 思路

元素只能被替换成数组中能整除它的值，因此每个位置的答案就是「数组中能整除它的最小值」；双重循环求出后累加为 64 位和。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
