# 2641. Cousins in Binary Tree II

[LeetCode](https://leetcode.com/problems/cousins-in-binary-tree-ii/)

## 思路

按层 BFS。堂兄弟不包含兄弟结点，因此对当前层每个结点：

1. 先求出下一层所有孩子的总和 `next_total`；
2. 再对每个结点求其两个孩子之和 `sib_sum`；
3. 孩子的新值为 `next_total - sib_sum`。

根结点没有堂兄弟，置为 0。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
