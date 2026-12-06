# 1590. Make Sum Divisible by P

[LeetCode](https://leetcode.com/problems/make-sum-divisible-by-p/)

## 思路

设整个数组和模 `p` 为 `rem`。删除的子数组和也必须模 `p` 等于 `rem`，
这样剩余部分才能被 `p` 整除。扫描一遍前缀和，用哈希表记录每个余数最后
出现的位置，就能得到最短的合法子数组。若最短长度等于数组长度，说明必须
删除整个数组，返回 -1。

## 复杂度

- 时间：O(n)（期望）
- 空间：O(p) 级别哈希表，实现中固定为 2^18 个槽位

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
