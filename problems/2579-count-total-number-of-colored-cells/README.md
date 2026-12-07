# 2579. Count Total Number of Colored Cells

[LeetCode](https://leetcode.com/problems/count-total-number-of-colored-cells/)

## 思路

第 1 分钟有 1 个格子；之后每一分钟，外层新增 `4(n-1)` 个格子。累加得到：

```
1 + 4 * (1 + 2 + ... + (n-1)) = 1 + 2n(n-1)
```

直接用 64 位整数计算，避免溢出。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
