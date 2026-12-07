# 86. Partition List

[LeetCode](https://leetcode.com/problems/partition-list/)

## 思路

用两条哑结点链表分别串起小于 x 与不小于 x 的结点，最后把后者接到前者尾部。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
