# 1314. Matrix Block Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/matrix-block-sum/)

## 思路

先对 `mat` 建二维前缀和 `pre`（尺寸 `(m+1) x (n+1)`，`pre[i][j]` 为左上角 `i x j` 子矩阵的和）。

对每个 `(i, j)`，把行区间裁剪为 `[max(0,i-k), min(m-1,i+k)]`、列区间同理，再用前缀和的四角公式 O(1) 求出矩形和：

```
sum = pre[r2+1][c2+1] - pre[r1][c2+1] - pre[r2+1][c1] + pre[r1][c1]
```

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn)
- 空间：O(mn)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
