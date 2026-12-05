# 696. Count Binary Substrings

[LeetCode](https://leetcode.com/problems/count-binary-substrings/)

## 思路

统计相邻的 0/1 分组长度，每组与前一组的较小值贡献子串数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
