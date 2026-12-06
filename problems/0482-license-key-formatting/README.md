# 482. License Key Formatting

[LeetCode](https://leetcode.com/problems/license-key-formatting/)

## 思路

先统计字母数字个数得到首组长度，再逐字符大写写入并按组插入连字符。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
