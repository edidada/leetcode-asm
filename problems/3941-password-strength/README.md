# 3941. Password Strength

[LeetCode](https://leetcode.com/problems/password-strength/)

## 思路

用 66 字节去重表（小写 26 + 大写 26 + 数字 10 + 特殊 4）标记出现过的字符，最后按类别分别乘 1/2/3/5 累计得分。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
