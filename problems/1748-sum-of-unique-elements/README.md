# 1748. Sum of Unique Elements

[LeetCode](https://leetcode.com/problems/sum-of-unique-elements/)

## 思路

题目保证元素范围在 1..100，因此用一个长度 101 的计数数组统计每个值出现的次数；再遍历 1..100，把出现次数恰好为 1 的值累加。

## 复杂度

- 时间：O(n + 100)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
