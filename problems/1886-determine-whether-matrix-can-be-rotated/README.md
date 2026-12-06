# 1886. Determine Whether Matrix Can Be Rotated

[LeetCode](https://leetcode.com/problems/determine-whether-matrix-can-be-rotated/)

## 思路

分别检查原矩阵顺时针旋转 0°、90°、180°、270° 后是否与目标矩阵相同。旋转公式：

- 90°：`result[i][j] = mat[n-1-j][i]`
- 180°：`result[i][j] = mat[n-1-i][n-1-j]`
- 270°：`result[i][j] = mat[j][n-1-i]`

四种情况逐一比较即可。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
