# 2022. Convert 1D Array Into 2D Array

[LeetCode](https://leetcode.com/problems/convert-1d-array-into-2d-array/)

## 思路

先校验 m*n 是否等于数组长度，不等直接返回空结果；相等时分 m 段切片，每段指向原数组的相应偏移，并写入列大小。

## 复杂度

- 时间：O(m)
- 空间：O(m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
