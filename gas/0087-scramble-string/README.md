# 87. Scramble String

[LeetCode](https://leetcode.com/problems/scramble-string/)

## 思路

记忆化搜索 solve(i,j,len)：长度 1 直接比字符；否则枚举切点 k，比较「不交换」(i,j,k)+(i+k,j+k,len-k) 和「交换」(i,j+len-k,k)+(i+k,j,len-k) 两种切法。结果存在 memo[len][i][j] 里（31³ 静态 int 数组，入口填 -1）。

## 复杂度

- 时间 O(n^4) 记忆化后，空间 O(n^3)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
