# 3128. Right Triangles

[LeetCode](https://leetcode.com/problems/right-triangles/)

## 思路

直角顶点必须在某个 1 上，另外两个 1 分别与该点同行、同列。
因此先统计每行和每列的 1 的个数，再枚举每个 1 作为直角顶点，
它对答案的贡献是 `(行内 1 数 - 1) * (列内 1 数 - 1)`。

## 复杂度

- 时间：O(mn)
- 空间：O(m + n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
