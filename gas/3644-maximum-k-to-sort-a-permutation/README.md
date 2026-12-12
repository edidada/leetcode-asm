# 3644. Maximum K to Sort a Permutation（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-k-to-sort-a-permutation/)

## 思路

`nums` 是 `0..n-1` 的排列，因此排好序时 `nums[i] == i`。

所有不在正确位置上的元素都必须至少参与一次交换。若交换条件为 `nums[i] AND nums[j] == k`，那么每个错位值都必须包含 `k` 的所有二进制位，所以 `k` 的上界是所有错位值的按位与。

这个上界也能取到：以该掩码作为 `k`，错位元素之间可以借助正确位置进行交换（题目保证排列可解）。

实现：扫描一次，对每个 `nums[i] != i` 的值做按位与；若没有错位元素则返回 0。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
