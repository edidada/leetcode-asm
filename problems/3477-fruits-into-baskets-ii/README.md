# 3477. Fruits Into Baskets II

[LeetCode](https://leetcode.com/problems/fruits-into-baskets-ii/)

## 思路

按顺序处理每个水果，在篮子中寻找第一个容量足够且尚未使用的篮子；找到就占用，找不到则计入无法放置的数量。用静态数组标记篮子是否已使用。

## 复杂度

- 时间：O(fruitsSize × basketsSize)
- 空间：O(basketsSize)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
