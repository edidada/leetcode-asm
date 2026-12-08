# 3277. Maximum XOR Score Subarray Queries

[LeetCode](https://leetcode.com/problems/maximum-xor-score-subarray-queries/)

## 思路

定义 `score(i,j)` 为子数组的异或分数，有递推
`score(i,j) = score(i,j-1) xor score(i+1,j)`，`score(i,i)=nums[i]`。
再令 `mx(i,j) = max(score(i,j), mx(i+1,j), mx(i,j-1))`，按区间长度递增填表，
每个查询 O(1) 取 `mx(l,r)`。

## 复杂度

- 时间：O(n^2 + q)
- 空间：O(n^2)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
