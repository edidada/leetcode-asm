# 3794. Reverse String Prefix

[LeetCode](https://leetcode.com/problems/reverse-string-prefix/)

## 思路

把前 k 个字符反转写回静态缓冲区，其余字符原样复制。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
