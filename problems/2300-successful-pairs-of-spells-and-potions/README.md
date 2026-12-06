# 2300. Successful Pairs of Spells and Potions

[LeetCode](https://leetcode.com/problems/successful-pairs-of-spells-and-potions/)

## 思路

先把药水升序排序。

对于每个咒语 `spell`，二分查找第一个满足 `spell * potion >= success` 的药水下标 `pos`。由于排序后乘积单调递增，所有从 `pos` 开始的药水都成功，因此成功配对数等于 `potionsSize - pos`。

乘积使用 64 位整数计算，避免 `int` 溢出。

## 复杂度

- 时间：O((n + m) log m)
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
