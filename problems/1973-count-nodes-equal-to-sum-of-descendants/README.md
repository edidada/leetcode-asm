# 1973. Count Nodes Equal to Sum of Descendants

[LeetCode](https://leetcode.com/problems/count-nodes-equal-to-sum-of-descendants/)

## 思路

后序遍历二叉树。递归函数返回以当前节点为根的子树所有节点值之和：

1. 分别递归左右子树，得到 `leftSum`、`rightSum`；
2. 当前节点的后代和即 `leftSum + rightSum`；
3. 若 `node->val` 等于该值，计数加一；
4. 返回 `node->val + leftSum + rightSum` 给父节点。

空树返回 0。节点值之和可能超过 32 位，用 64 位寄存器累加。

## 复杂度

- 时间：O(n)
- 空间：O(h)，h 为树高（递归栈）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
