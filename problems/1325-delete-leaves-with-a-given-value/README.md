# 1325. Delete Leaves With a Given Value

[LeetCode](https://leetcode.com/problems/delete-leaves-with-a-given-value/)

## 思路

典型的后序遍历：先递归处理左右子树并把返回值重新挂回，再判断当前节点。

当前节点在处理完子树后若「左右都为空且值等于 target」，则它已经成为目标叶子，返回 NULL 表示删除；否则返回自身。上层会持续把新出现的叶子删掉，直到稳定。

## 复杂度

- 时间：O(n)
- 空间：O(h) 递归栈
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
