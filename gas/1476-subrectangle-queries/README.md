# 1476. Subrectangle Queries（GAS 版）

[LeetCode](https://leetcode.com/problems/subrectangle-queries/)

## 思路

构造时把矩阵复制到静态的行优先缓冲区；矩形更新就直接遍历该范围内的单元覆写，单点查询按下标取值。数据规模很小，暴力更新即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1) 查询 / O(rows*cols) 更新
- 空间：O(rows*cols)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
