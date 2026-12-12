# 1090. Largest Values From Labels

[LeetCode](https://leetcode.com/problems/largest-values-from-labels/)

## 思路

按数值从大到小贪心选取：只要该标签已用次数还没到 `useLimit`、且已选个数没到 `numWanted`，就选这个元素。

排序用桶：数值范围只有 `0..20000`，用 `head[value]` 记录该值对应下标链表的头，`next[i]` 串起同值的元素，这样从大到小扫一遍桶即可，省掉排序。

## 复杂度

- 时间：O(n + V)
- 空间：O(n + V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。