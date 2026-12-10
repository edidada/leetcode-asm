# 841. Keys and Rooms

[LeetCode](https://leetcode.com/problems/keys-and-rooms/)

## 思路

从 0 号房间做 DFS：每进一个房间就把它所有钥匙对应的房间入栈，已访问过的跳过。最后比较访问数与房间数。

## 复杂度

- 时间：O(n + 钥匙总数)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
