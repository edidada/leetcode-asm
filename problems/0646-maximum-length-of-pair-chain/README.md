# 646. Maximum Length of Pair Chain

[LeetCode](https://leetcode.com/problems/maximum-length-of-pair-chain/)

## 思路

把数对拷进两块静态数组（左端点、右端点），按**右端点升序**插入排序。排序后贪心扫描：维护上一个已选数对的右端点 `cur`，若当前左端点大于 `cur` 就选上并更新 `cur`。右端点小的排在前面，贪心不会更差，得到最长链长度。

## 复杂度

- 时间：O(n^2)（插入排序；排序后贪心 O(n)）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。