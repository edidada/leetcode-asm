# 988. Smallest String Starting From Leaf

[LeetCode](https://leetcode.com/problems/smallest-string-starting-from-leaf/)

## 思路

从根 DFS，把沿途字符写进路径缓冲。到叶子时把路径逆序（叶子在前、根在后）展开成候选串，和当前最优串比较：先比长度，再逐字符比字典序，取更小者。

## 复杂度

- 时间：O(节点数 × 树高)
- 空间：O(树高)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。