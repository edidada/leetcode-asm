# 846. Hand of Straights

[LeetCode](https://leetcode.com/problems/hand-of-straights/)

## 思路

先判张数能否被组大小整除，再排序。之后反复取最小未使用的牌 `v`，在剩余牌里找 `v+1 … v+g-1` 各一张；任何一张缺失即失败。

## 复杂度

- 时间：O(n²)（排序 + 贪心扫描）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
