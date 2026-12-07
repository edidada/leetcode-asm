# 3079. Find the Sum of Encrypted Integers

[LeetCode](https://leetcode.com/problems/find-the-sum-of-encrypted-integers/)

## 思路

对每个整数逐位取出数字，记录最大数位和数字位数。加密值就是把最大数位重复相应位数，例如 `10 -> 11`、`21 -> 22`、`31 -> 33`。最后把所有加密值相加。

## 复杂度

- 时间：O(n × log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
