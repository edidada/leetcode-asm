# 2673. Make Costs of Paths Equal in a Binary Tree

[LeetCode](https://leetcode.com/problems/make-costs-of-paths-equal-in-a-binary-tree/)

## 思路

完全二叉树从下往上处理每个内部结点：把左右孩子的代价补齐到较大者，差额累加进答案；然后父结点的代价加上补齐后的较大值。处理到根即可让所有根到叶子的路径和相等。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
