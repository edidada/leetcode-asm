# 229. Majority Element II

[LeetCode](https://leetcode.com/problems/majority-element-ii/)

## 思路

Boyer-Moore 同时维护两个候选，最后再验证各自出现次数是否超过 n/3。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
