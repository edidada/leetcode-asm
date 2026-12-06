# 1524. Number of Sub-arrays With Odd Sum

[LeetCode](https://leetcode.com/problems/number-of-sub-arrays-with-odd-sum/)

## 思路

子数组和的奇偶性等于两个前缀和奇偶性的异或。遍历数组时维护当前前缀的奇偶性，
并统计此前偶数 / 奇数前缀的个数，把能组成奇数和的子数组数量累加，最后取模。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
