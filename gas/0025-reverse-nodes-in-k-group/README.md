# 25. Reverse Nodes in k-Group

[LeetCode](https://leetcode.com/problems/reverse-nodes-in-k-group/)

## 思路

哑结点 + 每组先探测第 k 个节点，记下 groupNext；把这一段就地反转（prev 从 groupNext 开始），再让 groupPrev.next 指向原第 k 个，并把 groupPrev 推到段尾。不足 k 个直接结束。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
