# 2600. K Items With the Maximum Sum

[LeetCode](https://leetcode.com/problems/k-items-with-the-maximum-sum/)

## 思路

为使和最大，应尽可能多地选取 1，不足时再选取 0，最后才选取 -1。先取 `min(k, numOnes)` 个 1；若还有剩余，被 0 消耗的部分不改变和；再剩余的每个 -1 使和减一。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
