# 2530. Maximal Score After Applying K Operations

[LeetCode](https://leetcode.com/problems/maximal-score-after-applying-k-operations/)

## 思路

直接在 `nums` 上原地建大顶堆。每次取堆顶元素累加到得分，并把堆顶替换为 `ceil(x / 3)`，再做一次下沉，重复 `k` 次。

## 复杂度

- 时间：O((n + k) log n)
- 空间：O(1)（原地堆）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
