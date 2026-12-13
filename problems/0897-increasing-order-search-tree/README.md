# 897. Increasing Order Search Tree

[LeetCode](https://leetcode.com/problems/increasing-order-search-tree/)

## 思路

中序遍历会按升序访问节点。遍历时用哑结点加尾指针，把每个访问到的节点挂到当前链尾的右指针上，并清空它的左右指针，最终得到一条只含右指针的链，返回哑结点的右孩子。

## 复杂度

- 时间 O(n)，空间 O(h)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
