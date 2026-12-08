# 3209. Number of Subarrays With AND Value of K

[LeetCode](https://leetcode.com/problems/number-of-subarrays-with-and-value-of-k/)

## 思路

枚举右端点，维护以当前右端点结尾的所有子数组的不同 AND 值及对应数量。加入新元素 x 时，把所有旧 AND 值与 x 相与，并合并相邻相同值。不同 AND 值最多约 30 个，因此总复杂度为 O(30n)。

## 复杂度

- 时间：O(30n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
