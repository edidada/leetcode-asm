# 389. Find the Difference

[LeetCode](https://leetcode.com/problems/find-the-difference/)

## 思路

把两个字符串的全部字符异或，多出来的字符会保留下来。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
