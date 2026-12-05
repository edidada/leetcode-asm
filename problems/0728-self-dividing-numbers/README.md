# 728. Self Dividing Numbers

[LeetCode](https://leetcode.com/problems/self-dividing-numbers/)

## 思路

逐个检查数字的每一位，收集所有自除数。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
