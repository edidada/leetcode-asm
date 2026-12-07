# 3133. Minimum Array End

[LeetCode](https://leetcode.com/problems/minimum-array-end/)

## 思路

数组严格递增，且所有元素的按位与等于 x，因此每个元素都必须包含 x 的全部 1 位。
把所有这样的数从小到大排列，第 n 个元素就是把 `n-1` 的二进制位从小到大
依次填入 x 的 0 位后得到的数，这也是最小的可能末项。

## 复杂度

- 时间：O(log n + log x)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
