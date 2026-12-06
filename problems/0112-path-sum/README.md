# 112. Path Sum

[LeetCode](https://leetcode.com/problems/path-sum/)

## 思路

递归时把 targetSum 减去当前结点值，叶子处判断剩余值是否等于结点值。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
