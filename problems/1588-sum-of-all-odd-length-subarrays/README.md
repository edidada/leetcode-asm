# 1588. Sum of All Odd Length Subarrays

[LeetCode](https://leetcode.com/problems/sum-of-all-odd-length-subarrays/)

## 思路

直接枚举所有奇数长度 `len = 1, 3, 5, ...` 和每个起始位置，累加窗口内
元素之和。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
