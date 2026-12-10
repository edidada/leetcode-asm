# 881. Boats to Save People

[LeetCode](https://leetcode.com/problems/boats-to-save-people/)

## 思路

排序后双指针：最重的人优先安排，若最轻的人能和他同船就一起走，否则最重的人独自一条船。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
