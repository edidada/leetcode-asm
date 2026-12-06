# 1852. Distinct Numbers in Each Subarray

[LeetCode](https://leetcode.com/problems/distinct-numbers-in-each-subarray/)

## 思路

维护长度为 `k` 的滑动窗口，用开放寻址哈希表记录窗口内每个值的出现次数，并维护当前不同值的个数。窗口右移时加入新元素、移除离开窗口的元素；某值的计数从 0 变 1 时不同值数加一，从 1 变 0 时减一。

## 复杂度

- 时间：O(n)（哈希表期望 O(1)）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
