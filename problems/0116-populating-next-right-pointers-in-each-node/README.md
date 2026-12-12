# 116. Populating Next Right Pointers in Each Node

[LeetCode](https://leetcode.com/problems/populating-next-right-pointers-in-each-node/)

## 思路

按层 BFS。静态队列按「层区间 `[start, end)`」遍历，逐个把节点的 `next` 指向同层下一个节点，最后一个置 0；同时把左右子节点追加到队列尾部。下一轮令 `start = 旧的 end` 即可。

## 复杂度

- 时间 O(n)，空间 O(n) 队列（另含 struct Node.next 原地写入）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
