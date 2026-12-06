# 2216. Minimum Deletions to Make Array Beautiful

[LeetCode](https://leetcode.com/problems/minimum-deletions-to-make-array-beautiful/)

## 思路

从左往右贪心配对：若当前这对元素相等，就删除前一个（跳过它），答案加一；
否则两个一起保留，前进两格。扫描结束后，保留下来的元素个数必须为偶数，
若为奇数就再删一个。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
