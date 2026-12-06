# 2106. Maximum Fruits Harvested After at Most K Steps

[LeetCode](https://leetcode.com/problems/maximum-fruits-harvested-after-at-most-k-steps/)

## 思路

最优路径一定覆盖某个连续的水果位置区间 `[l, r]`。覆盖该区间的最少步数为：

`(pos[r] - pos[l]) + min(|start - pos[l]|, |pos[r] - start|)`

先对水果数量做前缀和，再用双指针枚举右端点：步数超过 `k` 时右移左端点，随后用前缀和更新答案。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
