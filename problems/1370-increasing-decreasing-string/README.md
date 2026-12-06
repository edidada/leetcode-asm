# 1370. Increasing Decreasing String

[LeetCode](https://leetcode.com/problems/increasing-decreasing-string/)

## 思路

先统计 26 个字母的出现次数，并记录字符串总长度。
之后反复执行两轮：

1. 从 `a` 到 `z`，每遇到一个仍有剩余的字母就输出一次并减少计数；
2. 从 `z` 到 `a` 做同样的操作。

直到所有字符都输出完毕，最后补上字符串结束符。

## 复杂度

- 时间：O(26 · n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
