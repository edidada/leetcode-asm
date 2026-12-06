# 868. Binary Gap

[LeetCode](https://leetcode.com/problems/binary-gap/)

## 思路

逐位扫描二进制表示，记录上一个 1 的下标并更新最大间距。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
