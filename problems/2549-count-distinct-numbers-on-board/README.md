# 2549. Count Distinct Numbers on Board

[LeetCode](https://leetcode.com/problems/count-distinct-numbers-on-board/)

## 思路

当 `n == 1` 时，桌面上只有 1 且无法再加入新数；当 `n >= 2` 时，经过操作最终 1 到 n-1 都会出现，答案为 `n - 1`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
