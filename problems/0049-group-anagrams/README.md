# 49. Group Anagrams

[LeetCode](https://leetcode.com/problems/group-anagrams/)

## 思路

为每个字符串统计 26 个字母的出现次数作为签名，依次与已有分组的签名比较：相同就追加进该组，不同就新建一组；最后按组数一次性 malloc 指针数组、列数数组和每组内部的指针数组。

## 复杂度

- 时间 O(n·26·L)，空间 O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。