# 268. Missing Number

[LeetCode](https://leetcode.com/problems/missing-number/)

## 思路

把 0..n 与数组元素全部异或，成对出现的值抵消，剩下的就是缺失值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
