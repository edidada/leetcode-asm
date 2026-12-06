# 100. Same Tree

[LeetCode](https://leetcode.com/problems/same-tree/)

## 思路

先比较当前结点值，再递归比较左右子树；任一为空而另一个非空即不同。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
