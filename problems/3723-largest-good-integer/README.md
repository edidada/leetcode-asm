# 3723. Largest Good Integer

[LeetCode](https://leetcode.com/problems/largest-good-integer/)

## 思路

平方和随数字集中而增大，因此尽可能填 9；余数紧随其后，其余补 0，所得数同时满足位数与最大要求。

## 复杂度

- 时间：O(num)
- 空间：O(num)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
