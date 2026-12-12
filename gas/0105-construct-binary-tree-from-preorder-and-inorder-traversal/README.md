# 105. Construct Binary Tree from Preorder and Inorder Traversal

[LeetCode](https://leetcode.com/problems/construct-binary-tree-from-preorder-and-inorder-traversal/)

## 思路

递归建树。前序首元素是根，在中序里找到它的位置即可把区间切成左右两部分：左子树长度 `leftLen = idx - is`，前序左区间为 `[ps+1, ps+1+leftLen)`、右区间为 `[ps+1+leftLen, pe)`；中序左区间 `[is, idx)`、右区间 `[idx+1, ie)`。子树指针先存栈槽再 `malloc` 造节点。

## 复杂度

- 时间 O(n) 至 O(n·h)，空间 O(h) 递归栈或 O(|t|) DP

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
