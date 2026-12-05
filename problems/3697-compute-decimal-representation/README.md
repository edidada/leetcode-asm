# 3697. Compute Decimal Representation

[LeetCode](https://leetcode.com/problems/compute-decimal-representation/)

## 思路

将 `n` 不断除以 10，取出每一位数字及其位权。若该位数字非零，就把 `digit * place` 写入静态缓冲区。由于拆分是从低位到高位进行的，最后反转缓冲区即可得到降序结果。

## 复杂度

- 时间：O(log n)
- 空间：O(1)（不计返回值缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
