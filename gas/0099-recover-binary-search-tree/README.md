# 99. Recover Binary Search Tree

[LeetCode](https://leetcode.com/problems/recover-binary-search-tree/)

## 思路

中序遍历一遍，把节点指针顺序存进静态数组，再线性扫描找逆序对：第一次出现 `prev.val > cur.val` 时记下 `prev`，最后一次出现逆序时记下 `cur`，交换这两个节点的值即可。只改值不改结构，O(n) 时间、O(n) 额外空间（递归栈 + 指针数组）。

## 复杂度

- 时间 O(n·2^n) 级别或按题目规模（见实现），空间 O(输出规模)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
