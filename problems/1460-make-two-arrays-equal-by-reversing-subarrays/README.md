# 1460. Make Two Arrays Equal by Reversing Subarrays

[LeetCode](https://leetcode.com/problems/make-two-arrays-equal-by-reversing-subarrays/)

## 思路

反转任意子数组是一种置换操作，因此只要两个数组的元素多重集相同，就能互相转换。用计数数组统计 `target` 各值出现次数，再用 `arr` 抵消，最后检查所有计数是否归零。

## 复杂度

- 时间：O(n + 1000)
- 空间：O(1)（固定大小计数数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
