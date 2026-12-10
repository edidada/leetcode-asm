# 904. Fruit Into Baskets

[LeetCode](https://leetcode.com/problems/fruit-into-baskets/)

## 思路

滑动窗口 + 计数表：右指针逐个扩张，一旦窗口内种类超过 2 就从左侧收缩，并维护窗口内种类数，最后取最大窗口长度。

## 复杂度

- 时间：O(n)
- 空间：O(种类数)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
