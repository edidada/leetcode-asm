# 3282. Reach End of Array With Max Score

[LeetCode](https://leetcode.com/problems/reach-end-of-array-with-max-score/)

## 思路

路径上的每一次跳跃覆盖一段连续的下标区间，而该区间内每一步的贡献都是起点
的 `nums` 值。因此可以先把路径走到当前前缀最大值的位置，让它覆盖后续所有步。
答案即 `sum_{p=0}^{n-2} max(nums[0..p])`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
