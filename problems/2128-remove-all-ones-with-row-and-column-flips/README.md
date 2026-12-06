# 2128. Remove All Ones With Row and Column Flips

[LeetCode](https://leetcode.com/problems/remove-all-ones-with-row-and-column-flips/)

## 思路

翻转一行或一列只会改变该行（或该列）内部元素之间“相同/相反”的关系，不会改变两行对应位置异或的结果。因此所有行要么与第一行完全相同，要么与第一行逐位相反。逐行检查每一列与首列的异或是否一致即可。

## 复杂度

- 时间：O(m * n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
