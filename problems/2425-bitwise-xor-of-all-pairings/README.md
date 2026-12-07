# 2425. Bitwise XOR of All Pairings

[LeetCode](https://leetcode.com/problems/bitwise-xor-of-all-pairings/)

## 思路

`nums1[i]` 会与 `nums2` 的每个元素配对，共出现 `nums2Size` 次；`nums2[j]` 同理出现 `nums1Size` 次。异或只关心出现次数的奇偶性，因此根据两个数组长度的奇偶性组合两个数组的整体异或和即可。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
