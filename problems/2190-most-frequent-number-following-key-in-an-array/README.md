# 2190. Most Frequent Number Following Key In an Array

[LeetCode](https://leetcode.com/problems/most-frequent-number-following-key-in-an-array/)

## 思路

遍历数组，每当 `nums[i] == key` 时，把后继值 `nums[i + 1]` 的计数加一，同时维护出现次数最多的后继值。由于题目保证答案唯一，最后返回该值即可。

## 复杂度

- 时间：O(n + V)，`V = 1001`
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
