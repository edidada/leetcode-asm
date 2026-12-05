# 876. Middle of the Linked List

[LeetCode](https://leetcode.com/problems/middle-of-the-linked-list/)

## 思路

快慢指针：快指针每次走两步，慢指针每次走一步，快指针到尾时慢指针在中点。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
