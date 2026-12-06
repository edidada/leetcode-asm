# 217. Contains Duplicate

[LeetCode](https://leetcode.com/problems/contains-duplicate/)

## 思路

开放寻址哈希表：把元素按乘法散列落到 2^20 个槽位，线性探测检查是否重复。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
