# 275. H-Index

[LeetCode](https://leetcode.com/problems/h-index/)

## 思路

把引用数截断到 n 后计数，再从 n 向下累加，首次满足累计数 >= h 的 h 即答案。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
