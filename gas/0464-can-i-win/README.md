# 464. Can I Win

状压 DP + 记忆化。状态只由「已选数字集合 mask」决定（剩余目标 = desiredTotal - sum(mask)），memo[mask] ∈ {-1 未知, 0 必败, 1 必胜}。

- 入口剪枝：desiredTotal <= 0 返回 1；所有数字之和小于目标返回 0。
- 每次调用 canIWin 用 ep stosb 把前 1 << m 项重置为 0xFF（m ≤ 20，memo 1 MiB）。
- dfs 中枚举未使用的数字：若 i+1 >= remain 则当前玩家直接获胜；否则递归，对手必败则当前玩家必胜。
- 时间 O(2^m · m)，空间 O(2^m)。