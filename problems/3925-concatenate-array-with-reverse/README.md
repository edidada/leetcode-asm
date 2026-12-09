# 3925. Concatenate Array With Reverse

[LeetCode](https://leetcode.com/problems/concatenate-array-with-reverse/)

## 思路

一次遍历写入两个位置：`ans[i] = nums[i]` 与 `ans[n-1-i+n] = nums[i]`，返回长度 `2n` 的静态缓冲区。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
