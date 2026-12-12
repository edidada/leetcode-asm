# 2785. Sort Vowels in a String

[LeetCode](https://leetcode.com/problems/sort-vowels-in-a-string/)

## 思路

先把元音单独收集起来做插入排序（大小写 ASCII 一起排），再按原字符串中元音的位置依次写回，辅音位保持不变。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
