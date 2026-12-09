# 3819. Rotate Non Negative Elements

[LeetCode](https://leetcode.com/problems/rotate-non-negative-elements/)

## 思路

按原顺序收集非负元素，`k % m` 左旋后按「非负位置出现顺序」逐个填回，负数位置不动；结果复制到静态数组返回。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
