# 2471. Minimum Number of Operations to Sort a Binary Tree by Level

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-sort-a-binary-tree-by-level/)

## 思路

按层 BFS，收集每层的节点值。对一层而言，把当前位置映射到该值在有序序列中的
位置，可以得到一个置换；把置换排好所需的最少交换次数为

```
该层元素个数 - 置换环个数
```

层内排序使用自底向上归并排序，避免递归。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
