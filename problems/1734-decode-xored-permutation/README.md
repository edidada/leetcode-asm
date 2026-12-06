# 1734. Decode XORed Permutation

[LeetCode](https://leetcode.com/problems/decode-xored-permutation/)

## 思路

已知 `encoded[i] = perm[i] ^ perm[i+1]`，且 `perm` 是 `1..n` 的一个排列。

1. 计算 `X = 1 ^ 2 ^ ... ^ n`；
2. 把所有奇数下标的 `encoded` 异或起来，得到 `perm[1] ^ ... ^ perm[n-1]`；
3. 两者异或即为 `perm[0]`；
4. 利用 `perm[i+1] = perm[i] ^ encoded[i]` 递推得到整个排列。

题目保证 `n` 为奇数，因此 `perm[0]` 唯一。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
