# 2032. Two Out of Three

[LeetCode](https://leetcode.com/problems/two-out-of-three/)

## 思路

三个数组中的值范围是 1..100。分别为每个数组建立布尔集合（同一数组内
重复值只算一次），然后枚举 1..100，若某值出现在至少两个集合中就加入结果。

## 复杂度

- 时间：O(n1 + n2 + n3 + 100)
- 空间：O(1)（固定大小集合与结果缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
