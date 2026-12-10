# 927. Three Equal Parts

[LeetCode](https://leetcode.com/problems/three-equal-parts/)

## 思路

1 的总数必须能被 3 整除。把 1 按数量均分成三段，各自从第一个 1 开始逐位比较（末尾的 0 归最后一段），全部相同则返回分界下标。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
