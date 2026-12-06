# 1022. Sum of Root To Leaf Binary Numbers

[LeetCode](https://leetcode.com/problems/sum-of-root-to-leaf-binary-numbers/)

## 思路

前序递归把路径值左移一位再加上当前位，叶子处返回该值。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
