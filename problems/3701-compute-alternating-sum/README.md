# 3701. Compute Alternating Sum

[LeetCode](https://leetcode.com/problems/compute-alternating-sum/)

## 思路

遍历数组，偶数下标对应的元素加到结果中，奇数下标对应的元素从结果中减去。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
