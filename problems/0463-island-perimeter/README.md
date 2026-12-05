# 463. Island Perimeter

[LeetCode](https://leetcode.com/problems/island-perimeter/)

## 思路

每个陆地格子先算 4 条边，再减去与上方、左方相邻陆地的重复边。

## 复杂度

- 时间：O(m·n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
