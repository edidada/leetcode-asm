# 1898. Maximum Number of Removable Characters

[LeetCode](https://leetcode.com/problems/maximum-number-of-removable-characters/)

## 思路

删除的下标数量越多，`p` 越难成为 `s` 的子序列，具有单调性，因此可以二分
删除个数 `m`。

对于每个 `m`，给 `removable` 的前 `m` 个下标打上当前时间戳标记，再顺序扫描
`s`：跳过被标记的位置，用双指针判断 `p` 是否为剩余字符的子序列。时间戳避免了
每次检查都清空整个标记数组。

## 复杂度

- 时间：O((n + |p|) log removableSize)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
