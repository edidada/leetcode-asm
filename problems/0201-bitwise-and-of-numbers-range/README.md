# 201. Bitwise AND of Numbers Range

[LeetCode](https://leetcode.com/problems/bitwise-and-of-numbers-range/)

## 思路

区间内所有数按位与，等价于取 left 与 right 的公共前缀：两者不断右移直到相等，再把公共前缀左移回去。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
