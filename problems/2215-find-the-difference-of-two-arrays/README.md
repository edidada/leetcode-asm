# 2215. Find the Difference of Two Arrays

[LeetCode](https://leetcode.com/problems/find-the-difference-of-two-arrays/)

## 思路

对两个数组分别枚举：值不在对方数组里、且在自己结果里还没出现过时加入，最后两行各自返回。

## 复杂度

- 时间：O(n * m)
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
