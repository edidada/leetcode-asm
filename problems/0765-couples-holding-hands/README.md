# 765. Couples Holding Hands

[LeetCode](https://leetcode.com/problems/couples-holding-hands/)

## 思路

每个座位对 `(2i, 2i+1)` 上的两个人如果本来不是一对，就把这两人的情侣编号并入同一集合。一次交换能消掉一个置换环，答案 = 情侣数 − 并查集连通分量数。

## 复杂度

- 时间：O(n α(n))
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。