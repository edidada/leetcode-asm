# 4127. Maximum Billboard Revenue

[LeetCode](https://leetcode.com/problems/maximum-billboard-revenue/)

## 思路

先算两遍线性 DP：f[i] 表示前 i+1 座城市只建普通广告牌的最大收益，g[i] 表示从 i 往后的对称结果，合法前驱/后继用单调双指针定位。再枚举数字广告牌所在城市 i，收益为 boost * revenue[i] + f[p2] + g[q2]（左右两侧广告牌需与 i 至少相距 2*gap），与「全部普通广告牌」取最大。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
