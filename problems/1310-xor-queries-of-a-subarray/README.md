# 1310. XOR Queries of a Subarray

[LeetCode](https://leetcode.com/problems/xor-queries-of-a-subarray/)

## 思路

异或满足可减性：`pre[i] = arr[0] ^ ... ^ arr[i-1]`，则区间 `[l, r]` 的异或和为 `pre[r+1] ^ pre[l]`。

先线性预处理前缀异或数组，然后每个查询 O(1)。

## 复杂度

- 时间：O(n + q)
- 空间：O(n)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
