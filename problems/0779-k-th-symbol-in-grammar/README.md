# 779. K-th Symbol in Grammar

[LeetCode](https://leetcode.com/problems/k-th-symbol-in-grammar/)

## 思路

第 n 行第 k 个符号只取决于 k-1 的二进制中 1 的个数奇偶性：偶数个 1 为 0，奇数个 1 为 1。

## 复杂度

- 时间：O(log k)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动
