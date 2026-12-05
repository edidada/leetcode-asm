# 2544. Alternating Digit Sum

[LeetCode](https://leetcode.com/problems/alternating-digit-sum/)

## 思路

从最高位开始按 `+ - + -` 交替累加。由于除以 10 是从最低位开始取数，先统计总位数：位数为奇数时最低位取正号，否则取负号；随后每处理一位就翻转符号。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
