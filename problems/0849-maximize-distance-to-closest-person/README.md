# 849. Maximize Distance to Closest Person

[LeetCode](https://leetcode.com/problems/maximize-distance-to-closest-person/)

## 思路

记录每个已坐人的位置。最左侧空隙答案就是第一个 1 的下标，最右侧是 `n-1-最后一个1`，中间长度为 len 的空隙答案是 `(len+1)/2`。取最大值即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
