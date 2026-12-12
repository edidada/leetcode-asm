# 24. Swap Nodes in Pairs

[LeetCode](https://leetcode.com/problems/swap-nodes-in-pairs/)

## 思路

栈上哑结点，prev->first->second 改成 prev->second->first，然后 prev 前进到 first，只改指针不动值。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
