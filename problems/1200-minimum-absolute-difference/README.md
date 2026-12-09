# 1200. Minimum Absolute Difference

[LeetCode](https://leetcode.com/problems/minimum-absolute-difference/)

## 思路

升序排序后最小差值必然出现在相邻元素之间；求出最小差值后再扫一遍，把所有满足的相邻对收集起来。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
