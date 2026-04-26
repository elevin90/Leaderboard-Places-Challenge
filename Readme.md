# Leaderboard Places Calculation

![Platform Support](https://img.shields.io/badge/platforms-iOS%20%7C%20watchOS%20%7C%20macOS%20%7C%20tvOS-blue)

## Overview

This project implements a leaderboard ranking algorithm that assigns user places based on their scores and configurable minimum thresholds for the top 3 positions.

---


## Problem Description

Users participate in a competition and earn points. Based on their scores, they are ranked in a leaderboard.

However, the top 3 places have additional constraints:

- 🥇 1st place requires `score >= firstPlaceMinScore`
- 🥈 2nd place requires `score >= secondPlaceMinScore`
- 🥉 3rd place requires `score >= thirdPlaceMinScore`

If no user meets the requirement for a specific place, that place remains empty.

All remaining users are assigned places starting from 4.

---

## Example

Input:

```
Users: [100, 40]
Thresholds: [90, 80, 70]
```

Output:

```
Place 1 → 100
Place 2 → (empty)
Place 3 → (empty)
Place 4 → 40
```

---

## Solution Approach

1. Sort users by score (descending)
2. Assign top 3 places:
   - For each place, find the first user that satisfies the threshold
   - Remove assigned users from the candidate pool
3. Assign remaining users sequential places starting from 4

### Complexity

- Time: **O(n log n)** (due to sorting)

---

## Testing

The project includes XCTest-based tests executed inside a Playground environment.

Test coverage includes:
- No users qualifying for top 3
- Partial filling of top positions
- Gaps in leaderboard (e.g. missing 2nd place)
- Single user scenarios

A custom test observer is used to provide readable console output.

