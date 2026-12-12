# 1476. Subrectangle Queries

[LeetCode](https://leetcode.com/problems/subrectangle-queries/)

## 思路

构造时把矩阵复制到静态的行优先缓冲区；矩形更新就直接遍历该范围内的单元覆写，单点查询按下标取值。数据规模很小，暴力更新即可。

## 复杂度

- 时间：O(1) 查询 / O(rows*cols) 更新
- 空间：O(rows*cols)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
