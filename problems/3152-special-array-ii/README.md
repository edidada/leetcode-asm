# 3152. Special Array II

[LeetCode](https://leetcode.com/problems/special-array-ii/)

## 思路

子数组特殊等价于其中每一对相邻元素奇偶性都不同。预处理前缀和 `pref[i]`，
表示前 i 个位置中有多少对相邻元素奇偶性相同。查询 `[l, r]` 时，
若 `pref[r] - pref[l] == 0` 则该子数组特殊。

## 复杂度

- 时间：O(n + q)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
