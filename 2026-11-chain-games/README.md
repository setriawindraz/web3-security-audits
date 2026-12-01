# Chain Games (Polygon) - ValidatorShare Drain
- Root cause: restake() mints unbacked shares due to initialRewardPerShare = 0 on fresh contracts.
- Impact: ~36M CHAIN drained (~$20K) from StakeManager pool.
- PoC: See ChainGames_exp.sol. Run: forge test --match-contract ChainGamesExp -vv
