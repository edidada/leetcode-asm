# 3602. Hexadecimal and Hexatrigesimal Conversion

[LeetCode](https://leetcode.com/problems/hexadecimal-and-hexatrigesimal-conversion/)

## 思路

分别计算 `n²` 和 `n³`：前者不断除以 16 转换为十六进制，后者不断除以 36 转换为三十六进制。每段数字先逆序写入再翻转，最后把两段拼接在静态缓冲区中。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
