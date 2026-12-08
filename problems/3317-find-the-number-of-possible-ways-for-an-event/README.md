# 3317. Find the Number of Possible Ways for an Event

[LeetCode](https://leetcode.com/problems/find-the-number-of-possible-ways-for-an-event/)

## 思路

按“恰好使用了 `j` 个舞台”做 DP。`dp[j]` 表示前 `i` 个表演者分配到
`j` 个非空且有标号的舞台的方案数：

```
dp[j] = dp[j] * j + dp[j-1] * (x - j + 1)
```

前者让新人加入已有的某个舞台，后者让新人开启一个新舞台。
最后枚举使用的舞台数 `j`，每个舞台有 `y` 种评分，累加 `dp[j] * y^j`。

## 复杂度

- 时间：O(n · x)
- 空间：O(x)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
