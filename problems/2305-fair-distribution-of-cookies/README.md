# 2305. Fair Distribution of Cookies

[LeetCode](https://leetcode.com/problems/fair-distribution-of-cookies/)

## 思路

回溯枚举每块饼干分给哪个孩子。递归时维护每个孩子当前分到的饼干总量，以及当前
方案中的最大值。若某个孩子加入当前饼干后的最大值已经不小于已知最优解，就剪枝。
所有饼干分配完成后用当前最大值更新答案。

## 复杂度

- 时间：O(kⁿ)
- 空间：O(k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
