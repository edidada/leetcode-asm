# 1103. Distribute Candies to People

[LeetCode](https://leetcode.com/problems/distribute-candies-to-people/)

## 思路

按 1,2,3,... 递增发放，剩余不足时全部给出，用取模把序号映射到人。

## 复杂度

- 时间：O(sqrt(candies))
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
