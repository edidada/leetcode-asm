# 763. Partition Labels

[LeetCode](https://leetcode.com/problems/partition-labels/)

## 思路

先遍历一遍记录每个字母最后出现的位置；再从前往后扫描，维护当前段的结束位置 end（遇到字母就把 end 更新为其最后位置与 end 的较大值）。当扫描下标走到 end 时，这一段的所有字母都不会出现在后面，于是切分并继续。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
