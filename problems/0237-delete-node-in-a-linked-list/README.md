# 237. Delete Node in a Linked List

[LeetCode](https://leetcode.com/problems/delete-node-in-a-linked-list/)

## 思路

把下一个结点的值复制到当前结点，然后跳过下一个结点。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
