# 2562. Find the Array Concatenation Value

[LeetCode](https://leetcode.com/problems/find-the-array-concatenation-value/)

## 思路

左右双指针向中间移动，每次把左端与右端的十进制表示拼接成一个数并累加。
若最后只剩一个元素，直接把它加入答案。拼接结果可能达到 8 位数，因此使用 64 位累加。

## 复杂度

- 时间：O(n log V)，V 为元素最大值
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
