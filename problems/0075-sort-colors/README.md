# 75. Sort Colors

[LeetCode](https://leetcode.com/problems/sort-colors/)

## 思路

荷兰国旗三指针：0 交换到左区，2 交换到右区，1 直接跳过。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
