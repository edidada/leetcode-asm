# 817. Linked List Components

[LeetCode](https://leetcode.com/problems/linked-list-components/)

## 思路

先把 `nums` 中的值标进值域标记表，然后顺序扫链表：维护「上一个节点是否在集合中」。每当当前节点在集合中而前一个不在，就说明进入了一个新组件，计数加一。

## 复杂度

- 时间 O(n+m)，空间 O(max value)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
