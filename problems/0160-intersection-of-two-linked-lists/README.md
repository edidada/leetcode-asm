# 160. Intersection of Two Linked Lists

[LeetCode](https://leetcode.com/problems/intersection-of-two-linked-lists/)

## 思路

走完自己的链表就换到对方起点，两个指针走过相同总长度后必然在交点相遇。

## 复杂度

- 时间：O(m+n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
