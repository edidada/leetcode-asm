# 92. Reverse Linked List II

[LeetCode](https://leetcode.com/problems/reverse-linked-list-ii/)

## 思路

哑结点定位到左端点前驱，再用头插法把后续结点逐个搬到前驱之后。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
