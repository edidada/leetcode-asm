# 1213. Intersection of Three Sorted Arrays

[LeetCode](https://leetcode.com/problems/intersection-of-three-sorted-arrays/)

## 思路

三个指针分别指向三个有序数组的开头。若三个数相等就写入结果并同时后移；
否则把当前最小的那个指针后移，直到任意数组扫描完毕。
结果写入静态缓冲区，并通过 `returnSize` 返回长度。

## 复杂度

- 时间：O(n1 + n2 + n3)
- 空间：O(1) 额外空间（结果缓冲区除外）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
