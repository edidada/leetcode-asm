# 19. Remove Nth Node From End of List

[LeetCode](https://leetcode.com/problems/remove-nth-node-from-end-of-list/)

## 思路

哑结点 + 快慢指针保持 n 个间隔，快指针到尾时慢指针正好指向待删结点前驱。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
