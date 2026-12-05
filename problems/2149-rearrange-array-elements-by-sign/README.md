# 2149. Rearrange Array Elements by Sign

[LeetCode](https://leetcode.com/problems/rearrange-array-elements-by-sign/)

## 思路

使用两个写指针：正数依次放到下标 0、2、4、…，负数依次放到下标 1、3、5、…。这样既满足正负交替，也保持同类元素的相对顺序。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
