# 203. Remove Linked List Elements

[LeetCode](https://leetcode.com/problems/remove-linked-list-elements/)

## 思路

先跳过头部所有目标值，再用前驱指针就地摘除中间结点。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
