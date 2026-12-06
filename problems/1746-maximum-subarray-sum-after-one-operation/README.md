# 1746. Maximum Subarray Sum After One Operation

[LeetCode](https://leetcode.com/problems/maximum-subarray-sum-after-one-operation/)

## 思路

用两个状态做动态规划：

- `dp0`：当前子数组尚未使用平方操作时的最大和；
- `dp1`：当前子数组已经使用过平方操作时的最大和。

对每个元素 `x`：

```
new0 = max(dp0 + x, x)
new1 = max(dp1 + x, dp0 + x*x, x*x)
```

其中 `dp0 + x*x` 表示在当前位置使用平方，`x*x` 表示从当前元素重新开始并在它上面使用平方。答案是所有 `dp1` 的最大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
