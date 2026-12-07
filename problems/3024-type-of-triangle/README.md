# 3024. Type of Triangle

[LeetCode](https://leetcode.com/problems/type-of-triangle/)

## 思路

把三条边升序排序。若最短两边之和小于等于最长边，则不能构成三角形，返回 `"none"`；否则根据三边相等情况返回 `"equilateral"`、`"isosceles"` 或 `"scalene"`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
