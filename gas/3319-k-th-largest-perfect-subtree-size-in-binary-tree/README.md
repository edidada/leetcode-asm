# 3319. K-th Largest Perfect Subtree Size in Binary Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/k-th-largest-perfect-subtree-size-in-binary-tree/)

## 思路

后序遍历整棵树。对每个结点递归得到左右子树的信息：

- 左右子树都必须是完美二叉树；
- 且左右子树大小相等；
- 满足时当前子树也是完美二叉树，大小为 `2 * size + 1`。

把每个完美子树的大小收集起来，降序排序后取第 `k` 个；不足 `k` 个则返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)（排序）
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
