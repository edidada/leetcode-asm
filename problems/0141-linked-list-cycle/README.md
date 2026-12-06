# 141. Linked List Cycle

[LeetCode](https://leetcode.com/problems/linked-list-cycle/)

## 思路

快慢指针：快指针每次两步，若与慢指针相遇则有环。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
