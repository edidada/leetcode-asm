# 2490. Circular Sentence

[LeetCode](https://leetcode.com/problems/circular-sentence/)

## 思路

一次遍历：遇到空格时，比较空格前一个字符与空格后一个字符是否相同；同时记录字符串首字符和最后一个非空格字符。遍历结束后要求首字符等于末字符。任一条件不满足即返回 `false`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
