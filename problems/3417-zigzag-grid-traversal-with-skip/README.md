# 3417. Zigzag Grid Traversal With Skip

[LeetCode](https://leetcode.com/problems/zigzag-grid-traversal-with-skip/)

## 思路

按之字形顺序遍历网格：偶数行从左到右，奇数行从右到左。用一个全局
遍历序号记录位置，只收集序号为偶数的格子，写入静态缓冲区并返回。

## 复杂度

- 时间：O(R · C)
- 空间：O(R · C)（静态输出缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
