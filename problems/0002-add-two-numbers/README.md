# 2. Add Two Numbers

[LeetCode](https://leetcode.com/problems/add-two-numbers/)

## 思路

逐位相加并维护进位，用静态结点池构造结果链表。

## 复杂度

- 时间：O(max(m,n))
- 空间：O(max(m,n))

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
