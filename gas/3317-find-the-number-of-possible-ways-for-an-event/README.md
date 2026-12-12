# 3317. Find the Number of Possible Ways for an Event（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-number-of-possible-ways-for-an-event/)

## 思路

按“恰好使用了 `j` 个舞台”做 DP。`dp[j]` 表示前 `i` 个表演者分配到
`j` 个非空且有标号的舞台的方案数：

```
dp[j] = dp[j] * j + dp[j-1] * (x - j + 1)
```

前者让新人加入已有的某个舞台，后者让新人开启一个新舞台。
最后枚举使用的舞台数 `j`，每个舞台有 `y` 种评分，累加 `dp[j] * y^j`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · x)
- 空间：O(x)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
