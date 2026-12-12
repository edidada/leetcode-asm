# 3936. Minimum Swaps to Move Zeros to End

[LeetCode](https://leetcode.com/problems/minimum-swaps-to-move-zeros-to-end/)

## 思路

先统计 0 的个数 `z`，那么最后 `z` 个位置必须全是 0；这段区间里出现的非 0 元素个数就是最少交换次数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
