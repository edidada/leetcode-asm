# 1609. Even Odd Tree

[LeetCode](https://leetcode.com/problems/even-odd-tree/)

## 思路

按层进行 BFS。对每一层记录层号与上一个节点的值：

- 偶数层（0 开始）要求所有节点值为奇数，且从左到右严格递增；
- 奇数层要求所有节点值为偶数，且从左到右严格递减。

层内任一条件不满足即返回 `false`，全部遍历完返回 `true`。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
