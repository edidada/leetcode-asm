# 3151. Special Array I

[LeetCode](https://leetcode.com/problems/special-array-i/)

## 思路

遍历相邻元素，比较它们的奇偶性是否不同；只要有一对相同就返回 false。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
