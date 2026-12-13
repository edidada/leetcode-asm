# 413. Arithmetic Slices

[LeetCode](https://leetcode.com/problems/arithmetic-slices/)

## 思路

线性扫描相邻差值：连续相等时以当前位置结尾的等差子数组个数加一，并累加到答案；差值变化时计数清零。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。