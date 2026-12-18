# EventForge extraction report - wanderburg

source: E:\dev\truegear-mods\dump\wanderburg\dump.cs
generated: 2026-12-18T16:57:50 by eventforge 0.1.0

types: 19398   methods: 137263   candidates: 2153   kept: 2153

## Categories

| category | events | best |
|---|---|---|
| impact | 500 | ActivateEnvironmentWithManager.OnTriggerEnter (0.99) |
| progression | 442 | MC.CompleteBossSpawnUIReveal (0.88) |
| ui | 345 | GM.EnterPauseMenu (0.90) |
| item | 256 | ItemCollectorV2.CollectDropPrefabImmediately (0.90) |
| combat | 242 | Module2BackDash.SpawnFreeFlightProjectile (0.72) |
| death | 121 | AgentStateUI.OnDeathAnim (0.88) |
| damage | 99 | Agent.TakeDamage (0.99) |
| movement | 74 | Module2BackDash.ApplyNitroMiniDash (0.87) |
| status | 37 | Agent.OnBurn(float) (0.86) |
| signal | 37 | AgentVehicle.onSitDown (0.45) |

## Player candidates

- **VM** (Assembly-CSharp.dll) score 0.97: hp fields ['currentHP', 'maxHP'], damage methods ['TakeDamage', 'ApplyShieldDamage', 'TakeDamageAnimation', 'DamageFeedbackInit', 'OnTakeDamageFlash']
- **Agent** (Assembly-CSharp.dll) score 0.73: hp fields ['maxHP', 'currentHP'], damage methods ['get_SuppressArtifactKillEffectsForCurrentDamage', 'get_LastResolvedDamageAmount', 'get_CanReceiveDamage', 'TakeDamageWithArtifactKillEffectSuppression', 'ApplyDamageWithArtifactKillEffectSuppression', 'TakeDamage', 'ApplyDamage', 'OnLethalDamageApplied']

## Top 60 events overall

| score | id | category | signature |
|---|---|---|---|
| 0.99 | `ActivateEnvironmentWithManager.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `ActiveModuleSaw.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `ActiveModuleSaw.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |
| 0.99 | `Agent.TakeDamage` | damage | `public virtual void TakeDamage(float damage, bool directApply, int damageType, bool damageFeedback)` |
| 0.99 | `Agent.TakeDamageWithArtifactKillEffectSuppression` | damage | `public void TakeDamageWithArtifactKillEffectSuppression(float damage, bool directApply, int damageType, bool damageFeedback, bool suppressArtifactKillEffects)` |
| 0.99 | `Agent.TryConsumeKnockbackCollisionDamage` | impact | `public bool TryConsumeKnockbackCollisionDamage(out float damage, out int damageType, out bool suppressArtifactKillEffects)` |
| 0.99 | `AgentStructure.TakeDamage` | damage | `public override void TakeDamage(float damage, bool directApply, int damageType, bool damageFeedback)` |
| 0.99 | `AgentUnit.TakeDamage` | damage | `public override void TakeDamage(float damage, bool directApply, int damageType, bool damageFeedback)` |
| 0.99 | `AgentVehicle.EnableRamCollisionChain` | impact | `public void EnableRamCollisionChain(float duration, float minimumImpactSpeed, float velocityTransferMultiplier, float knockUpDuration, int maxAdditionalTargets, float originalRamDamage, float secondaryDamageMultiplier)` |
| 0.99 | `AgentVehicle.OnCollisionEnter` | impact | `private void OnCollisionEnter(Collision collision)` |
| 0.99 | `AgentVehicle.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `AgentVehicle.ReceiveRamCollisionChainImpact` | impact | `private void ReceiveRamCollisionChainImpact(AgentVehicle.RamCollisionChainContext context, Vector3 direction, float speed)` |
| 0.99 | `AgentVehicle.TakeDamage` | damage | `public override void TakeDamage(float damage, bool directApply, int damageType, bool damageFeedback)` |
| 0.99 | `AgentVehicle.TryApplyKnockbackCollisionArtifactDamage` | impact | `private void TryApplyKnockbackCollisionArtifactDamage(Collider other, bool allowEnvironment)` |
| 0.99 | `AttackModuleRam.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `AttractionZone.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `AttractionZone.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |
| 0.99 | `AutoTurret.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `AutoTurret.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |
| 0.99 | `BiomeCollider.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `BiomeCollider.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |
| 0.99 | `BiomeLock.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `BossMouth.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `BossMouth.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |
| 0.99 | `CaptainBurningTouchCollisionRelay.OnCollisionEnter` | impact | `private void OnCollisionEnter(Collision collision)` |
| 0.99 | `DamageZone2.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `DamageZone2.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |
| 0.99 | `DamageZoneSimple.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `DamageZoneSimple.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |
| 0.99 | `EnemyAttackTriggerHandler.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `EventCompound.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `EventTriggerHandler.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `FlameZone.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `FlameZone.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |
| 0.99 | `ForceMageStorm.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `ForceMageZone.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `GameStatisticsTracker.NotifyDamageTaken` | damage | `public void NotifyDamageTaken(float actualHealthDamage)` |
| 0.99 | `GameStatisticsTracker.NotifyModuleDamage` | damage | `public void NotifyModuleDamage(ModuleDamageIdentity source, float damage)` |
| 0.99 | `Harvester.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `HealthStation.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `ItemCollectorV2.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `Mine.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `Module2Ramme.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `OnTriggerEvent.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `OnTriggerEvent.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |
| 0.99 | `OverworldLevel.OnTriggerEnter` | impact | `public void OnTriggerEnter(Collider other)` |
| 0.99 | `OverworldLevel.OnTriggerExit` | impact | `public void OnTriggerExit(Collider other)` |
| 0.99 | `OverworldVehicleController.OnCollisionEnter` | impact | `private void OnCollisionEnter(Collision collision)` |
| 0.99 | `ProjectileAbsorber.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `ProjectileV2.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `RoamingStorm.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `RoamingStorm.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |
| 0.99 | `ShakeOnTrigger.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider c)` |
| 0.99 | `ShakeOnTrigger.OnTriggerExit` | impact | `private void OnTriggerExit(Collider c)` |
| 0.99 | `SimpleCrushEnemies.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `SimpleDamageZone.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `SimpleDamageZone.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |
| 0.99 | `SlowField.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `SourcererDamageZone.OnTriggerEnter` | impact | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `SourcererDamageZone.OnTriggerExit` | impact | `private void OnTriggerExit(Collider other)` |

## combat (242)

| score | id | signature |
|---|---|---|
| 0.72 | `Module2BackDash.SpawnFreeFlightProjectile` | `private void SpawnFreeFlightProjectile(GameObject prefab, Vector3 spawnPosition, Vector3 direction, float range, float damage, float travelSpeed, bool burn, float burnDuration, float addedBurnDuration = 0)` |
| 0.72 | `Module2_SideFlamethrower.ConfigureFreeFlightProjectile` | `private void ConfigureFreeFlightProjectile(ProjectileV2 projectile, Vector3 targetPosition, float damage, float speed, float burnDuration)` |
| 0.72 | `ProjAfterEffect.FillProjectilePositions` | `private void FillProjectilePositions(int count, float radius)` |
| 0.72 | `ProjAfterEffect.SpawnProjectile` | `private void SpawnProjectile(GameObject prefab, Vector3 spawnPosition, Vector3 destination, float damage)` |
| 0.72 | `ArtifactSystem.NotifyModuleActiveAbilityUsed` | `public void NotifyModuleActiveAbilityUsed(Module2 module)` |
| 0.72 | `GameStatisticsTracker.NotifyModuleActiveAbilityUsed` | `public void NotifyModuleActiveAbilityUsed(Module2 module)` |
| 0.72 | `Module2BackDash.FireBackwardProjectileCone` | `private void FireBackwardProjectileCone(int projectileCountOverride = -1)` |
| 0.72 | `Module2BackDash.OnAutoAttack` | `private void OnAutoAttack()` |
| 0.72 | `Module2_SideFlamethrower.ApplyVehicleTierAutoAttackSizeBonus` | `private void ApplyVehicleTierAutoAttackSizeBonus()` |
| 0.71 | `BossKanoningen.ResumeAutomaticTurretFire` | `private void ResumeAutomaticTurretFire()` |
| 0.71 | `BossKanoningen.SuppressAutomaticTurretFire` | `private void SuppressAutomaticTurretFire(bool cancelCurrentFire)` |
| 0.70 | `Agent.RecalculateAttackSpeed` | `public virtual void RecalculateAttackSpeed()` |
| 0.70 | `AttackModuleV2.ResetExternalAttackIntervalMultiplier` | `public void ResetExternalAttackIntervalMultiplier()` |
| 0.70 | `AttackModuleV2.StopAutomaticAttackLoop` | `public void StopAutomaticAttackLoop(bool cancelCurrentFire)` |
| 0.70 | `DeveloperUtility.ReloadSceneAsBiome` | `public void ReloadSceneAsBiome(string biomeID)` |
| 0.70 | `Module2.AdvanceAutoAttackCooldownForArtifact` | `public void AdvanceAutoAttackCooldownForArtifact(float additionalRecoveredSeconds)` |
| 0.70 | `Module2.OnActiveFireEnd` | `public void OnActiveFireEnd()` |
| 0.70 | `Module2.OnFireVolleyUtility` | `public void OnFireVolleyUtility()` |
| 0.70 | `Module2BackMineLayer.FireAbility` | `private void FireAbility()` |
| 0.68 | `Module2BackDash.FireActiveDoubleFireBall` | `private void FireActiveDoubleFireBall()` |
| 0.68 | `ArtifactSystem.ApplyElectricArrowToProjectile` | `private void ApplyElectricArrowToProjectile(ProjectileV2 projectile)` |
| 0.68 | `Module2TopArcher.ApplyLegendaryProjectileEffects` | `private void ApplyLegendaryProjectileEffects(ProjectileV2 projectile)` |
| 0.68 | `ProjectileV2.BeginProjectileLifecycle` | `private void BeginProjectileLifecycle()` |
| 0.67 | `AgentUnit.TriggerUnitBoundAttackVFX` | `private void TriggerUnitBoundAttackVFX()` |
| 0.66 | `ProjectileV2.QueryAoeOverlapSphere` | `private int QueryAoeOverlapSphere(Vector3 position, float radius, int layerMask)` |
| 0.66 | `AbilityComboRefund.OnModuleAbilityUsed` | `private void OnModuleAbilityUsed(Module2 module)` |
| 0.65 | `AgentUnit.RecalculateAttackSpeed` | `public override void RecalculateAttackSpeed()` |
| 0.65 | `AttackModuleV2.RocketReloadAnim` | `public IEnumerator RocketReloadAnim()` |
| 0.65 | `GM.ReloadScene` | `public static void ReloadScene()` |
| 0.65 | `Module2TopMortar.OnFireAnimation` | `public IEnumerator OnFireAnimation()` |
| 0.64 | `ActiveAbilityButton.RefreshAutoAttackTimingBar` | `private void RefreshAutoAttackTimingBar()` |
| 0.64 | `ActiveAbilityButton.ResetAutoAttackTimingBar` | `private void ResetAutoAttackTimingBar()` |
| 0.64 | `AllyAttacksScript.Attack` | `private void Attack()` |
| 0.64 | `AutoTurret.Attack` | `private void Attack(Agent target)` |
| 0.64 | `BossPyramidScript.DisableAllAttackObjects` | `private void DisableAllAttackObjects()` |
| 0.64 | `BossTankSpinnerScript.DisableAttackOutput` | `private void DisableAttackOutput()` |
| 0.64 | `EnemyHammerAttack.Attack` | `private void Attack()` |
| 0.64 | `RocketCastleBossScript.Phase0Attack` | `private void Phase0Attack()` |
| 0.64 | `RocketCastleBossScript.Phase1Attack` | `private void Phase1Attack()` |
| 0.64 | `RocketCastleBossScript.StopAttackModules` | `private void StopAttackModules()` |
| 0.64 | `TankSnapperScript.StartSnapAttackIfAvailable` | `private void StartSnapAttackIfAvailable()` |
| 0.64 | `MC.AssignActiveAbility` | `public void AssignActiveAbility(int slot, Module2 am)` |
| 0.64 | `MC.RefreshActiveAbilityHUD` | `public void RefreshActiveAbilityHUD()` |
| 0.64 | `Modul2Merchant.OnFirePassive` | `private void OnFirePassive()` |
| 0.64 | `Module2AnimatedObject.OnFire` | `private void OnFire()` |
| 0.64 | `Module2AnimatedObject.OnFireEnd` | `private void OnFireEnd()` |
| 0.64 | `Module2Arms.OnFire` | `private void OnFire()` |
| 0.64 | `Module2Arms.OnFirePassive` | `private void OnFirePassive()` |
| 0.64 | `Module2BackBarracks.OnFire` | `private void OnFire()` |
| 0.64 | `Module2BackBarracks.OnFirePassive` | `private void OnFirePassive()` |
| 0.64 | `Module2BackDash.OnFire` | `private void OnFire()` |
| 0.64 | `Module2BackMineLayer.OnFire` | `private void OnFire()` |
| 0.64 | `Module2BackMineLayer.OnFirePassive` | `private void OnFirePassive()` |
| 0.64 | `Module2BackTrail.OnFire` | `private void OnFire()` |
| 0.64 | `Module2BackTrail.OnFirePassive` | `private void OnFirePassive()` |
| 0.64 | `Module2Ballista.OnFire` | `private void OnFire()` |
| 0.64 | `Module2Ballista.OnFirePassive` | `private void OnFirePassive()` |
| 0.64 | `Module2Barracks.OnFire` | `private void OnFire()` |
| 0.64 | `Module2Barracks.OnFirePassive` | `private void OnFirePassive()` |
| 0.64 | `Module2Canoneer.OnFirePassive` | `private void OnFirePassive()` |
| ... | 182 more | |

## damage (99)

| score | id | signature |
|---|---|---|
| 0.99 | `Agent.TakeDamage` | `public virtual void TakeDamage(float damage, bool directApply, int damageType, bool damageFeedback)` |
| 0.99 | `Agent.TakeDamageWithArtifactKillEffectSuppression` | `public void TakeDamageWithArtifactKillEffectSuppression(float damage, bool directApply, int damageType, bool damageFeedback, bool suppressArtifactKillEffects)` |
| 0.99 | `AgentStructure.TakeDamage` | `public override void TakeDamage(float damage, bool directApply, int damageType, bool damageFeedback)` |
| 0.99 | `AgentUnit.TakeDamage` | `public override void TakeDamage(float damage, bool directApply, int damageType, bool damageFeedback)` |
| 0.99 | `AgentVehicle.TakeDamage` | `public override void TakeDamage(float damage, bool directApply, int damageType, bool damageFeedback)` |
| 0.99 | `GameStatisticsTracker.NotifyDamageTaken` | `public void NotifyDamageTaken(float actualHealthDamage)` |
| 0.99 | `GameStatisticsTracker.NotifyModuleDamage` | `public void NotifyModuleDamage(ModuleDamageIdentity source, float damage)` |
| 0.99 | `VM.TakeDamage` | `public void TakeDamage(float damage, int damageType, bool trueDamage)` |
| 0.98 | `MoreMountains.Feel.BarbarianEnemy.TakeDamage` | `public virtual void TakeDamage(int damage)` |
| 0.95 | `RunBalancingRecorder.NotifyModuleDamage` | `public static void NotifyModuleDamage(ModuleDamageIdentity source, float damage)` |
| 0.90 | `DamageZone2.DealDamage` | `private void DealDamage()` |
| 0.90 | `ProjectileV2.DealDamageToEnemy` | `private void DealDamageToEnemy(Agent a, bool onlyApplyDamage)` |
| 0.90 | `ProjectileV2.DealDamageToPlayer` | `private void DealDamageToPlayer()` |
| 0.90 | `SpiderLegController2.DealStepDamage` | `private void DealStepDamage(Vector3 targetPos)` |
| 0.90 | `VM.OnTakeDamageFlash` | `private void OnTakeDamageFlash()` |
| 0.89 | `VM.ApplyShieldDamage` | `private float ApplyShieldDamage(float damage)` |
| 0.88 | `Agent.ApplyDamage` | `public virtual void ApplyDamage()` |
| 0.88 | `Agent.ApplyDamageWithArtifactKillEffectSuppression` | `public void ApplyDamageWithArtifactKillEffectSuppression(bool suppressArtifactKillEffects)` |
| 0.87 | `BossDeathDamageCap.CapDamage` | `public float CapDamage(float damage)` |
| 0.87 | `DamageNumberManager.ShowBurnDamage` | `public static void ShowBurnDamage(float damage, Transform followTarget, Vector3 worldPosition)` |
| 0.86 | `DamageNumberManager.SpawnDamageNumber` | `private void SpawnDamageNumber(float damage, Transform followTarget, Vector3 worldPosition, Nullable<Color> colorOverride, string textPrefix = "")` |
| 0.86 | `ProjAfterEffect.DamageEnemiesInRadius` | `private void DamageEnemiesInRadius(Vector3 center, float radius, float damage, float stunDuration, bool applyStun)` |
| 0.86 | `RunBalancingRecorder.RecordModuleDamage` | `private void RecordModuleDamage(ModuleDamageIdentity source, float damage)` |
| 0.85 | `ActiveModuleSaw.DealDamage` | `private void DealDamage()` |
| 0.85 | `MC.TakeDamageDirectFeedback` | `private IEnumerator TakeDamageDirectFeedback()` |
| 0.85 | `RoamingStorm.DealDamageRoutine` | `private IEnumerator DealDamageRoutine()` |
| 0.85 | `VM.TakeDamageAnimation` | `private IEnumerator TakeDamageAnimation(bool minor)` |
| 0.83 | `AgentVehicle.ApplyDamage` | `public override void ApplyDamage()` |
| 0.82 | `Agent.OnLethalDamageApplied` | `protected virtual void OnLethalDamageApplied(int damageType, bool suppressArtifactKillEffects)` |
| 0.82 | `Module2_SideFlamethrower.ApplyLegendarySlotDamageFactor` | `private void ApplyLegendarySlotDamageFactor(GameObject sourcePrefab, GameObject spawnedObject)` |
| 0.82 | `TankSnapperScript.ApplySnapDamage` | `private void ApplySnapDamage()` |
| 0.80 | `GM.TestingUtilityToogleDamageNumbers` | `public void TestingUtilityToogleDamageNumbers()` |
| 0.80 | `OptionsManager.ToggleDamageNumbers` | `public void ToggleDamageNumbers(bool isEnabled)` |
| 0.80 | `VM.DamageFeedbackInit` | `public void DamageFeedbackInit()` |
| 0.80 | `AgentStructure.TakeDamageAnimation` | `private IEnumerator TakeDamageAnimation()` |
| 0.80 | `AgentUnit.TakeDamageAnimation` | `private IEnumerator TakeDamageAnimation()` |
| 0.80 | `AgentVehicle.TakeDamageAnimation` | `private IEnumerator TakeDamageAnimation()` |
| 0.77 | `AgentStructure.RestartTakeDamageAnimation` | `private void RestartTakeDamageAnimation()` |
| 0.77 | `AgentStructure.StopTakeDamageAnimation` | `private void StopTakeDamageAnimation()` |
| 0.77 | `AgentUnit.RestartTakeDamageAnimation` | `private void RestartTakeDamageAnimation()` |
| 0.77 | `AgentVehicle.OnLethalDamageApplied` | `protected override void OnLethalDamageApplied(int damageType, bool suppressArtifactKillEffects)` |
| 0.77 | `AgentVehicle.RestartTakeDamageAnimation` | `private void RestartTakeDamageAnimation()` |
| 0.77 | `AgentVehicle.TryPlayTakeDamageParticles` | `private void TryPlayTakeDamageParticles()` |
| 0.77 | `BossHealthReduction.ApplyDamageNextFrame` | `private IEnumerator ApplyDamageNextFrame()` |
| 0.77 | `SimpleDamageZone.OwnerCanDealDamage` | `private bool OwnerCanDealDamage()` |
| 0.74 | `AgentStateUI.RequestDamageMovementFeedback` | `private void RequestDamageMovementFeedback()` |
| 0.74 | `AgentStateUI.RequestRecentDamageAnimation` | `private void RequestRecentDamageAnimation()` |
| 0.74 | `AgentStateUI.SyncRecentDamageImmediate` | `private void SyncRecentDamageImmediate()` |
| 0.74 | `Boss.DamageNearbyEnemiesOnDeath` | `private void DamageNearbyEnemiesOnDeath()` |
| 0.74 | `FlameZone.DamageTick` | `private void DamageTick()` |
| 0.74 | `Module2BackBarracks.RecalculateDamageAndEffects` | `private void RecalculateDamageAndEffects()` |
| 0.74 | `NewModuleOption.ConfigureDamageTypeTagFeedback` | `private void ConfigureDamageTypeTagFeedback(IList<InfoTag> tags)` |
| 0.74 | `NewModuleOption.HideAllDamageTypeFrames` | `private void HideAllDamageTypeFrames()` |
| 0.74 | `ProjectileV2.AOEDamage` | `private void AOEDamage()` |
| 0.74 | `ProjectileV2.CacheAuthoredAttackDamage` | `private void CacheAuthoredAttackDamage()` |
| 0.74 | `ProjectileV2.RecordExecuteDamage` | `private void RecordExecuteDamage(Agent target)` |
| 0.74 | `ProjectileV2.RestoreAuthoredAttackDamage` | `private void RestoreAuthoredAttackDamage()` |
| 0.74 | `ProjectileV2.ShowReservedLockOnDamageFeedback` | `private void ShowReservedLockOnDamageFeedback()` |
| 0.74 | `RoamingStorm.BuildDamageTargetSnapshot` | `private void BuildDamageTargetSnapshot()` |
| 0.74 | `RoamingStorm.TryStartDamageTick` | `private void TryStartDamageTick()` |
| ... | 39 more | |

## death (121)

| score | id | signature |
|---|---|---|
| 0.88 | `AgentStateUI.OnDeathAnim` | `public void OnDeathAnim()` |
| 0.88 | `Soundmanager.OnDeath` | `public void OnDeath()` |
| 0.82 | `Boss.TriggerBossDeathEffects` | `private void TriggerBossDeathEffects()` |
| 0.82 | `BossRammeMortarPhases.OnBossDeath` | `private void OnBossDeath()` |
| 0.80 | `Agent.Death` | `public virtual void Death()` |
| 0.80 | `Agent.DespawnWithDeathFeedbackNoRewards` | `public void DespawnWithDeathFeedbackNoRewards()` |
| 0.80 | `ArtifactSystem.CountDeathTags` | `public void CountDeathTags(List<ArtifactSystem.AgentTag> tags)` |
| 0.80 | `ArtifactSystem.CountVehicleDeath` | `public void CountVehicleDeath()` |
| 0.80 | `CameraRig.StartDeathZoom` | `public void StartDeathZoom()` |
| 0.80 | `DeathAnimationVehicle.StartDeathAnimation` | `public void StartDeathAnimation()` |
| 0.80 | `MC.DieImmediately` | `public void DieImmediately()` |
| 0.80 | `VM.Death` | `public void Death()` |
| 0.77 | `Necronomicon.OnMagicUnitKill` | `private void OnMagicUnitKill()` |
| 0.75 | `AgentStructure.Death` | `public override void Death()` |
| 0.75 | `AgentVehicle.Death` | `public override void Death()` |
| 0.75 | `CameraRig.DeathZoom` | `public IEnumerator DeathZoom()` |
| 0.75 | `AgentVehicle.onDeath` | (UnityEvent field) |
| 0.75 | `Endscreen.additionalGameoverEvent` | (UnityEvent field) |
| 0.74 | `Agent.InvokeAgentDeathListenersSafely` | `private void InvokeAgentDeathListenersSafely()` |
| 0.69 | `AgentStateUI.DeathAnim` | `private IEnumerator DeathAnim(int version)` |
| 0.69 | `AgentUnit.UpdateVirtualDeathPlayerCollisionState` | `private void UpdateVirtualDeathPlayerCollisionState()` |
| 0.69 | `DeathAnimationVehicle.DeathAnim` | `private IEnumerator DeathAnim()` |
| 0.69 | `Remains.DeathAnim` | `private IEnumerator DeathAnim()` |
| 0.69 | `BiomeLock.DestroyAfterTime` | `public IEnumerator DestroyAfterTime(int time)` |
| 0.64 | `ProjectileZone.SelfKill` | `private IEnumerator SelfKill()` |
| 0.64 | `AchievementManager.OnDestroyBoss` | `private void OnDestroyBoss()` |
| 0.64 | `AchievementManager.OnDestroyVehicle` | `private void OnDestroyVehicle()` |
| 0.62 | `Destroyer.Destroy` | `public void Destroy()` |
| 0.62 | `ForceMageZone.SelfDestroy` | `public void SelfDestroy()` |
| 0.62 | `GM.TestingUtilityImmidiatelyDestroyBoss` | `public void TestingUtilityImmidiatelyDestroyBoss()` |
| 0.62 | `ProjectileV2.DirectDestroy` | `public void DirectDestroy()` |
| 0.62 | `SimulatedAgentGroup.DestroyGroup` | `public void DestroyGroup()` |
| 0.62 | `WaveSpawner.DestroyCurrentBoss` | `public void DestroyCurrentBoss()` |
| 0.59 | `MoreMountains.Feedbacks.DemoBall.ProgrammedDeath` | `protected virtual IEnumerator ProgrammedDeath()` |
| 0.56 | `AdditonalEffect.DestroySelf` | `private void DestroySelf()` |
| 0.56 | `Agent.DestroyNonPooledAgent` | `private void DestroyNonPooledAgent(float delay = 0)` |
| 0.56 | `Crater.SelfDestroy` | `private void SelfDestroy()` |
| 0.56 | `DamageZone2.SelfDestroy` | `private void SelfDestroy()` |
| 0.56 | `FlameZone.SelfDestroy` | `private void SelfDestroy()` |
| 0.56 | `ForceMageStorm.SelfDestroy` | `private void SelfDestroy()` |
| 0.56 | `ItemV2.DestroyPointer` | `private void DestroyPointer()` |
| 0.56 | `Loadout.DestroyCurrentArtifactPreview` | `private void DestroyCurrentArtifactPreview()` |
| 0.56 | `Magnet.SelfDestroy` | `private void SelfDestroy()` |
| 0.56 | `Module2_SideFlamethrower.DestroyLegendaryAObjects` | `private void DestroyLegendaryAObjects()` |
| 0.56 | `ProjAfterEffect.DestroySelf` | `private void DestroySelf()` |
| 0.56 | `ProjectileV2.SelfDestroy` | `private void SelfDestroy()` |
| 0.56 | `Remains.SelfDestroy` | `private void SelfDestroy()` |
| 0.56 | `SpiderLegController2.DestroyDetachedObjects` | `private void DestroyDetachedObjects()` |
| 0.55 | `TMPEffects.Timeline.TMPAnimatorTrackMixer.OnPlayableDestroy` | `public override void OnPlayableDestroy(Playable playable)` |
| 0.55 | `Unity.Cinemachine.CinemachinePlayableMixer.OnPlayableDestroy` | `public override void OnPlayableDestroy(Playable playable)` |
| 0.55 | `UnityEngine.Playables.PlayableBehaviour.OnPlayableDestroy` | `public virtual void OnPlayableDestroy(Playable playable)` |
| 0.55 | `UnityEngine.Timeline.ActivationControlPlayable.OnPlayableDestroy` | `public override void OnPlayableDestroy(Playable playable)` |
| 0.55 | `UnityEngine.Timeline.ActivationMixerPlayable.OnPlayableDestroy` | `public override void OnPlayableDestroy(Playable playable)` |
| 0.55 | `UnityEngine.Timeline.BasicPlayableBehaviour.OnPlayableDestroy` | `public virtual void OnPlayableDestroy(Playable playable)` |
| 0.55 | `UnityEngine.Timeline.DirectorControlPlayable.OnPlayableDestroy` | `public override void OnPlayableDestroy(Playable playable)` |
| 0.55 | `UnityEngine.Timeline.PrefabControlPlayable.OnPlayableDestroy` | `public override void OnPlayableDestroy(Playable playable)` |
| 0.55 | `UnityEngine.VFX.VisualEffectControlTrackMixerBehaviour.OnPlayableDestroy` | `public override void OnPlayableDestroy(Playable playable)` |
| 0.54 | `System.Net.WebRequestStream.KillBuffer` | `internal void KillBuffer()` |
| 0.52 | `CW.Common.CwChild.DestroyGameObjectIfInvalid` | `public void DestroyGameObjectIfInvalid()` |
| 0.52 | `CW.Common.CwChild.DestroyGameObjectIfInvalidAll` | `public void DestroyGameObjectIfInvalidAll()` |
| ... | 61 more | |

## impact (500)

| score | id | signature |
|---|---|---|
| 0.99 | `ActivateEnvironmentWithManager.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `ActiveModuleSaw.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `ActiveModuleSaw.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `Agent.TryConsumeKnockbackCollisionDamage` | `public bool TryConsumeKnockbackCollisionDamage(out float damage, out int damageType, out bool suppressArtifactKillEffects)` |
| 0.99 | `AgentVehicle.EnableRamCollisionChain` | `public void EnableRamCollisionChain(float duration, float minimumImpactSpeed, float velocityTransferMultiplier, float knockUpDuration, int maxAdditionalTargets, float originalRamDamage, float secondaryDamageMultiplier)` |
| 0.99 | `AgentVehicle.OnCollisionEnter` | `private void OnCollisionEnter(Collision collision)` |
| 0.99 | `AgentVehicle.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `AgentVehicle.ReceiveRamCollisionChainImpact` | `private void ReceiveRamCollisionChainImpact(AgentVehicle.RamCollisionChainContext context, Vector3 direction, float speed)` |
| 0.99 | `AgentVehicle.TryApplyKnockbackCollisionArtifactDamage` | `private void TryApplyKnockbackCollisionArtifactDamage(Collider other, bool allowEnvironment)` |
| 0.99 | `AttackModuleRam.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `AttractionZone.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `AttractionZone.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `AutoTurret.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `AutoTurret.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `BiomeCollider.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `BiomeCollider.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `BiomeLock.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `BossMouth.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `BossMouth.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `CaptainBurningTouchCollisionRelay.OnCollisionEnter` | `private void OnCollisionEnter(Collision collision)` |
| 0.99 | `DamageZone2.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `DamageZone2.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `DamageZoneSimple.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `DamageZoneSimple.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `EnemyAttackTriggerHandler.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `EventCompound.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `EventTriggerHandler.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `FlameZone.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `FlameZone.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `ForceMageStorm.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `ForceMageZone.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `Harvester.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `HealthStation.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `ItemCollectorV2.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `Mine.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `Module2Ramme.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `OnTriggerEvent.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `OnTriggerEvent.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `OverworldLevel.OnTriggerEnter` | `public void OnTriggerEnter(Collider other)` |
| 0.99 | `OverworldLevel.OnTriggerExit` | `public void OnTriggerExit(Collider other)` |
| 0.99 | `OverworldVehicleController.OnCollisionEnter` | `private void OnCollisionEnter(Collision collision)` |
| 0.99 | `ProjectileAbsorber.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `ProjectileV2.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `RoamingStorm.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `RoamingStorm.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `ShakeOnTrigger.OnTriggerEnter` | `private void OnTriggerEnter(Collider c)` |
| 0.99 | `ShakeOnTrigger.OnTriggerExit` | `private void OnTriggerExit(Collider c)` |
| 0.99 | `SimpleCrushEnemies.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `SimpleDamageZone.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `SimpleDamageZone.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `SlowField.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `SourcererDamageZone.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `SourcererDamageZone.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `SpecialArea.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `SpecialArea.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `TriggerEnterDamage.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `TriggerHandler.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `TriggerHandler.OnTriggerExit` | `private void OnTriggerExit(Collider other)` |
| 0.99 | `TriggerHandlerUIReserve.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| 0.99 | `TriggerPositionIncrement.OnTriggerEnter` | `private void OnTriggerEnter(Collider other)` |
| ... | 440 more | |

## item (256)

| score | id | signature |
|---|---|---|
| 0.90 | `ItemCollectorV2.CollectDropPrefabImmediately` | `public void CollectDropPrefabImmediately(GameObject dropPrefab)` |
| 0.87 | `VM.Heal` | `public void Heal(float amount)` |
| 0.83 | `ItemV2.OnCollect` | `public void OnCollect()` |
| 0.82 | `ItemCollectorV2.PlayPickupSound` | `private void PlayPickupSound()` |
| 0.80 | `GM.UpgradeQueueUpgradeInstalled` | `public void UpgradeQueueUpgradeInstalled()` |
| 0.80 | `HealInsteadOfUpgrade.TryApplyAutomaticHealForUnavailableUpgrade` | `public static bool TryApplyAutomaticHealForUnavailableUpgrade(VM vehicle)` |
| 0.76 | `NewModuleOption.ApplyWholeCardFeedback` | `private void ApplyWholeCardFeedback(float progress, float intensity)` |
| 0.76 | `SpiderLegController2.IsProtectedStepPickup` | `private static bool IsProtectedStepPickup(Collider hitCollider, ResourceScriptV2 resource)` |
| 0.75 | `AM.CollectCoinsGlobally` | `public void CollectCoinsGlobally()` |
| 0.75 | `Agent.CollectDropsOnAbsorb` | `public void CollectDropsOnAbsorb(ItemCollectorV2 collector)` |
| 0.75 | `BossKanoningen.AutoCollectBossTurrets` | `public void AutoCollectBossTurrets()` |
| 0.75 | `HealInsteadOfUpgrade.Heal` | `public void Heal()` |
| 0.75 | `ItemV2.IsPickupSuppressed` | `public bool IsPickupSuppressed()` |
| 0.75 | `VM.HealToMax` | `public void HealToMax()` |
| 0.74 | `ItemV2.DespawnSuppressedPickup` | `private void DespawnSuppressedPickup()` |
| 0.73 | `AM.OnPlayerVehicleUpgradeDisableAgentUI` | `public void OnPlayerVehicleUpgradeDisableAgentUI()` |
| 0.73 | `ItemV2.OnDrop` | `public void OnDrop()` |
| 0.70 | `ArtifactSystem.CountConsumeTags` | `public void CountConsumeTags(List<ArtifactSystem.AgentTag> tags)` |
| 0.70 | `ItemV2.IsBlockedHealthPickupPrefab` | `public static bool IsBlockedHealthPickupPrefab(GameObject prefab)` |
| 0.70 | `ResourceScriptV2.IsHealthPickupPrefab` | `public static bool IsHealthPickupPrefab(GameObject prefab)` |
| 0.70 | `Steamworks.NativeMethods.ISteamInventory_ConsumeItem` | `public static extern bool ISteamInventory_ConsumeItem(IntPtr instancePtr, out SteamInventoryResult_t pResultHandle, SteamItemInstanceID_t itemConsume, uint unQuantity)` |
| 0.70 | `Steamworks.NativeMethods.ISteamInventory_SendItemDropHeartbeat` | `public static extern void ISteamInventory_SendItemDropHeartbeat(IntPtr instancePtr)` |
| 0.69 | `BossKanoningen.AutoCollectTurretsIfNeeded` | `private void AutoCollectTurretsIfNeeded()` |
| 0.69 | `Module2ElectricMage.CollectActiveTargets` | `private void CollectActiveTargets()` |
| 0.69 | `Module2TopArcher.CollectInstantiationPoints` | `private void CollectInstantiationPoints()` |
| 0.69 | `VP.CollectVehicleChoiceBonusStats` | `private void CollectVehicleChoiceBonusStats(int stage, int variant, List<BonusVehicleStats> result)` |
| 0.67 | `Module2BackBarracks.ApplyUpgradeStateToUnit` | `private void ApplyUpgradeStateToUnit(AgentVehicle unit)` |
| 0.67 | `Module2BackBarracks.OnSpecialOrLegendaryUpgrade` | `private void OnSpecialOrLegendaryUpgrade()` |
| 0.67 | `Module2BackMineLayer.OnModuleUpgrade` | `private void OnModuleUpgrade()` |
| 0.67 | `Module2Ballista.OnUpgradeModel` | `private void OnUpgradeModel()` |
| 0.67 | `Module2Ramme.OnUpgradeModuleSize` | `private void OnUpgradeModuleSize()` |
| 0.66 | `Harvester.AbsorbSpecialDrop` | `private static void AbsorbSpecialDrop(Collider other)` |
| 0.66 | `CoinPurse.TestCoinShake` | `public void TestCoinShake()` |
| 0.66 | `Harvester.SpawnFeedbackCoin` | `public void SpawnFeedbackCoin()` |
| 0.66 | `VM.BlockPlayerCoinCollection` | `public void BlockPlayerCoinCollection()` |
| 0.66 | `VM.UnblockCoinCollection` | `public void UnblockCoinCollection()` |
| 0.65 | `EPOOutline.Demo.Doughnut.Collect` | `public void Collect(GameObject collector)` |
| 0.65 | `GM.SelectUpgradeOption` | `public void SelectUpgradeOption(int chosenOption)` |
| 0.65 | `GM.SelectVehicleUpgrade` | `public void SelectVehicleUpgrade(int chosenOption)` |
| 0.65 | `GM.SkipCurrentUpgradeSelection` | `public void SkipCurrentUpgradeSelection()` |
| 0.65 | `GM.TestingUtilityUpgradeVehicleTier` | `public void TestingUtilityUpgradeVehicleTier()` |
| 0.65 | `GM.UpgradeQueueRequestUpdate` | `public void UpgradeQueueRequestUpdate()` |
| 0.65 | `Module2.UpgradeModule` | `public void UpgradeModule(ModuleUpgrade upgrade, int internalRarity, bool forPreview, bool onVehicleUpgrade, List<int> selectedCoreAttributes, List<int> selectedAdditionalAttributes)` |
| 0.65 | `Module2.UpgradeModuleSize` | `public void UpgradeModuleSize()` |
| 0.65 | `ModuleSelection.VehicleUpgradeChosen` | `public void VehicleUpgradeChosen(int upgradeNumber)` |
| 0.65 | `Steamworks.NativeMethods.ISteamInventory_TriggerItemDrop` | `public static extern bool ISteamInventory_TriggerItemDrop(IntPtr instancePtr, out SteamInventoryResult_t pResultHandle, SteamItemDef_t dropListDefinition)` |
| 0.64 | `ItemExplosion.DropItem` | `private IEnumerator DropItem(GameObject g, Vector3 pos)` |
| 0.64 | `ItemV2.GlobalCollectCor` | `private IEnumerator GlobalCollectCor(float delay, float flightTime, int version)` |
| 0.64 | `RunBalancingRecorder.OnGoldCollected` | `private void OnGoldCollected()` |
| 0.63 | `Inventory.Client.TriggerItemDrop` | `public static void TriggerItemDrop(SteamItemDef_t item, Action<InventoryResult> callback)` |
| 0.63 | `UnityEngine.EventSystems.EventTrigger.OnDrop` | `public virtual void OnDrop(PointerEventData eventData)` |
| 0.62 | `ModuleSelection.ApplyVehicleUpgradeDelayed` | `private IEnumerator ApplyVehicleUpgradeDelayed(float delay, float secondDelay, int upgradeNumber)` |
| 0.62 | `GoldPotentialAudit.ScanCurrentGeneratedMapGold` | `public void ScanCurrentGeneratedMapGold()` |
| 0.62 | `GoldPotentialAudit.WriteLastScanToBiomeBaseGold` | `public void WriteLastScanToBiomeBaseGold()` |
| 0.62 | `Loadout.StartGoldCountingAnimation` | `public void StartGoldCountingAnimation()` |
| 0.60 | `Heathen.SteamworksIntegration.SteamInventoryItemData.ConsumeMany` | `public void ConsumeMany(int quantity)` |
| 0.60 | `Heathen.SteamworksIntegration.SteamInventoryItemData.ConsumeOne` | `public void ConsumeOne()` |
| 0.60 | `Inventory.Client.ConsumeItem` | `public static void ConsumeItem(SteamItemInstanceID_t itemConsume, uint quantity, Action<InventoryResult> callback)` |
| 0.60 | `ItemCollectorV2.ReleaseExternalItemClaim` | `public void ReleaseExternalItemClaim(ItemV2 item)` |
| 0.60 | `Module2BackBarracks.ConfigureCoinCollection` | `private void ConfigureCoinCollection(AgentVehicle unit)` |
| ... | 196 more | |

## movement (74)

| score | id | signature |
|---|---|---|
| 0.87 | `Module2BackDash.ApplyNitroMiniDash` | `private void ApplyNitroMiniDash()` |
| 0.78 | `DriveFeedback.OnStartSprint` | `public void OnStartSprint()` |
| 0.78 | `DriveFeedback.OnStopSprint` | `public void OnStopSprint()` |
| 0.74 | `Module2BackDash.NitroMiniDashLoop` | `private IEnumerator NitroMiniDashLoop()` |
| 0.73 | `MoreMountains.Feel.BounceFeedbacks.PlayJump` | `public virtual void PlayJump()` |
| 0.73 | `InfoBoxManager.OnDidntUseBoost` | `public void OnDidntUseBoost()` |
| 0.73 | `VM.ApplyArtifactMaxNitroDelta` | `public void ApplyArtifactMaxNitroDelta(float delta)` |
| 0.71 | `SpiderLegController2.TakeStepAnimation` | `private IEnumerator TakeStepAnimation(int legIndex, float duration, Vector3 startPos, Vector3 targetPos)` |
| 0.70 | `Jump.JumpCoroutine` | `public IEnumerator JumpCoroutine()` |
| 0.67 | `BoostGUI.OnBoostStartFeedback` | `private void OnBoostStartFeedback()` |
| 0.67 | `BoostGUI.OnBoostStopFeedback` | `private void OnBoostStopFeedback()` |
| 0.67 | `Module2BackDash.OnNitroEnd` | `private void OnNitroEnd()` |
| 0.67 | `Module2BackDash.OnNitroStart` | `private void OnNitroStart()` |
| 0.67 | `VM.ApplyBrakeState` | `private void ApplyBrakeState(bool playFeedback)` |
| 0.65 | `BoostGUI.StartBoost` | `public void StartBoost()` |
| 0.65 | `BoostGUI.StopBoost` | `public void StopBoost()` |
| 0.65 | `GM.TestingUtilityToggleNitro` | `public void TestingUtilityToggleNitro()` |
| 0.65 | `Lumberjack.GainNitroOnTreeEaten` | `public void GainNitroOnTreeEaten()` |
| 0.65 | `MC.StartBoost` | `public void StartBoost()` |
| 0.65 | `MC.StopBoost` | `public void StopBoost()` |
| 0.65 | `VM.Brake` | `public void Brake()` |
| 0.65 | `VM.MaxNitro` | `public void MaxNitro()` |
| 0.65 | `VM.StartBoost` | `public void StartBoost()` |
| 0.65 | `VM.StopBoost` | `public void StopBoost()` |
| 0.64 | `Module2BackDash.ExecuteActiveDash` | `private void ExecuteActiveDash(float dashDuration)` |
| 0.64 | `Module2BackDash.StopDashSound` | `private void StopDashSound()` |
| 0.64 | `SpiderLegController.OnTakeStep` | `private void OnTakeStep()` |
| 0.62 | `SpiderLegController2.SimulateStepForPreview` | `public void SimulateStepForPreview()` |
| 0.60 | `MoreMountains.Feel.Snake.Teleport` | `public virtual void Teleport()` |
| 0.60 | `MoreMountains.Feel.GettingStartedTutorialHeroReference.OnJump` | (UnityEvent field) |
| 0.59 | `AgentVehicleSkin.OnStepTakenFeedback` | `private IEnumerator OnStepTakenFeedback()` |
| 0.59 | `AgentVehicleSkin.TakeStep` | `private IEnumerator TakeStep(int legIndex, float delay)` |
| 0.59 | `HandCrank.GainNitroOnUnitEaten` | `private void GainNitroOnUnitEaten()` |
| 0.59 | `Module2BackBarracks.UpdateTargetMovementBoost` | `private void UpdateTargetMovementBoost(AgentVehicle unit, bool shouldHaveBoost)` |
| 0.59 | `MoreMountains.Feel.BounceManager.Jump` | `protected virtual void Jump()` |
| 0.59 | `MoreMountains.Feel.Duck.Jump` | `protected virtual void Jump()` |
| 0.59 | `MoreMountains.Feel.GettingStartedTutorialHeroReference.Jump` | `private void Jump()` |
| 0.59 | `OverworldVehicleController.ClearVehicleTrailsAfterTeleport` | `private IEnumerator ClearVehicleTrailsAfterTeleport()` |
| 0.59 | `OverworldVehicleController.UpdateBoost` | `private void UpdateBoost()` |
| 0.59 | `OverworldVehicleController.UpdateSkidFeedback` | `private void UpdateSkidFeedback()` |
| 0.59 | `SimpleLegController.OnStepTakenFeedback` | `private IEnumerator OnStepTakenFeedback()` |
| 0.59 | `SimpleLegController.TakeStep` | `private IEnumerator TakeStep(int legIndex, float delay)` |
| 0.59 | `VM.BoostCheck` | `private void BoostCheck()` |
| 0.59 | `VM.ResetControllerStickIdleBrakeState` | `private void ResetControllerStickIdleBrakeState()` |
| 0.59 | `VM.StabilizeDirectionalControllerAfterBoost` | `private void StabilizeDirectionalControllerAfterBoost()` |
| 0.56 | `AgentVehicleSkin.ClearLegStepCoroutineHandles` | `private void ClearLegStepCoroutineHandles()` |
| 0.56 | `AgentVehicleSkin.StartLegStepCoroutines` | `private void StartLegStepCoroutines()` |
| 0.56 | `AgentVehicleSkin.StopLegStepCoroutines` | `private void StopLegStepCoroutines()` |
| 0.56 | `SpiderLegController2.StepTaken` | `private void StepTaken(Vector3 targetPos)` |
| 0.55 | `MoreMountains.Tools.MMViewportEdgeTeleporter.OnTeleport` | (UnityEvent field) |
| 0.54 | `BoostGUI.BoostReminder` | `private IEnumerator BoostReminder()` |
| 0.54 | `RitterRostScript.PeriodicallyBoost` | `private IEnumerator PeriodicallyBoost()` |
| 0.54 | `System.Linq.Expressions.Interpreter.LabelInfo.ValidateJump` | `private void ValidateJump(LabelScopeInfo reference)` |
| 0.54 | `VM.IsNitroInputHeld` | `private bool IsNitroInputHeld()` |
| 0.54 | `VM.NitroRecoveryProcess` | `private IEnumerator NitroRecoveryProcess()` |
| 0.52 | `MoreMountains.Feedbacks.MMSequencer.ToggleStep` | `public virtual void ToggleStep(int stepIndex)` |
| 0.49 | `ChocDino.UIFX.DistanceMap.ProcessJumpFlood` | `private RenderTexture ProcessJumpFlood(RenderTexture srcTexture, RenderTexture flipTexture, RenderTexture flopTexture)` |
| 0.49 | `MoreMountains.Feel.FeelSquashAndStretchCarController.TeleportSequence` | `protected virtual IEnumerator TeleportSequence()` |
| 0.49 | `MoreMountains.Feel.Snake.TeleportCo` | `protected virtual IEnumerator TeleportCo()` |
| 0.49 | `System.Linq.Expressions.Interpreter.InterpretedFrame.IsJumpHappened` | `internal bool IsJumpHappened()` |
| ... | 14 more | |

## progression (442)

| score | id | signature |
|---|---|---|
| 0.88 | `MC.CompleteBossSpawnUIReveal` | `public void CompleteBossSpawnUIReveal()` |
| 0.82 | `CameraRig.CompleteBossSpawnSequence` | `private void CompleteBossSpawnSequence(bool restoreTimeScale)` |
| 0.79 | `WaveSpawner.MigrateLegacyNeutralWaveSpawnDistance` | `private void MigrateLegacyNeutralWaveSpawnDistance()` |
| 0.79 | `WaveSpawner.SpawnGlobalWave` | `private void SpawnGlobalWave(EnemyWave.SpawnPattern spawnPattern)` |
| 0.78 | `MoreMountains.Feedbacks.MMMiniPoolableObject.TriggerOnSpawnComplete` | `public virtual void TriggerOnSpawnComplete()` |
| 0.77 | `GameStatisticsTracker.HandlePauseCheckpoint` | `private void HandlePauseCheckpoint()` |
| 0.75 | `GameStatisticsTracker.PrepareForSaveCheckpoint` | `public void PrepareForSaveCheckpoint()` |
| 0.75 | `SaveLoad.SaveRunCheckpoint` | `public void SaveRunCheckpoint()` |
| 0.75 | `StatisticsDebugTester.ForcePauseCheckpointSave` | `public void ForcePauseCheckpointSave()` |
| 0.75 | `VP.ActivateSpawnEffectStage2` | `public void ActivateSpawnEffectStage2()` |
| 0.74 | `AM.OnRoundStart` | `public void OnRoundStart()` |
| 0.74 | `WaveSpawner.SpawnAllDirectionsWave` | `private int SpawnAllDirectionsWave(EnemyWave wave, WaveSpawner.SpawnPrefabData prefabData, int agentCount)` |
| 0.74 | `WaveSpawner.SpawnDoubleOppositeWave` | `private int SpawnDoubleOppositeWave(EnemyWave wave, WaveSpawner.SpawnPrefabData prefabData, int agentCount)` |
| 0.74 | `WaveSpawner.SpawnGroupSurroundWave` | `private int SpawnGroupSurroundWave(EnemyWave wave, WaveSpawner.SpawnPrefabData prefabData, int agentCount)` |
| 0.74 | `WaveSpawner.SpawnPlayerDirectionWave` | `private int SpawnPlayerDirectionWave(EnemyWave wave, WaveSpawner.SpawnPrefabData prefabData, int agentCount)` |
| 0.74 | `WaveSpawner.SpawnRandomDirectionWave` | `private int SpawnRandomDirectionWave(EnemyWave wave, WaveSpawner.SpawnPrefabData prefabData, int agentCount)` |
| 0.74 | `WaveSpawner.SpawnSurroundWave` | `private int SpawnSurroundWave(EnemyWave wave, WaveSpawner.SpawnPrefabData prefabData, int agentCount)` |
| 0.74 | `WaveSpawner.SpawnWave` | `private int SpawnWave(EnemyWave wave)` |
| 0.74 | `WaveSpawner.SpawnWaveWithDistanceOverride` | `private int SpawnWaveWithDistanceOverride(EnemyWave wave, float spawnDistanceOverride)` |
| 0.73 | `MoreMountains.Tools.MMPoolableObject.TriggerOnSpawnComplete` | `public virtual void TriggerOnSpawnComplete()` |
| 0.73 | `Agent.ApplySpawnSpeedMultiplier` | `public virtual void ApplySpawnSpeedMultiplier(float multiplier)` |
| 0.73 | `Agent.CompleteAbsorption` | `public void CompleteAbsorption()` |
| 0.73 | `ArtifactSystem.NotifyBossSpawnSequenceCompleted` | `public void NotifyBossSpawnSequenceCompleted(Agent boss)` |
| 0.73 | `ItemCollectorV2.CompleteExternalItemCollection` | `public void CompleteExternalItemCollection(ItemV2 item)` |
| 0.73 | `MC.BeginBossSpawnUIReveal` | `public void BeginBossSpawnUIReveal()` |
| 0.70 | `MoreMountains.Feedbacks.MMFloatingTextSpawner.OnMMFloatingTextSpawnEvent` | `public virtual void OnMMFloatingTextSpawnEvent(MMChannelData channelData, Vector3 spawnPosition, string value, Vector3 direction, float intensity, bool forceLifetime = False, float lifetime = 1, bool forceColor = False, Gradient animateColorGradient, bool useUnscaledTime = False)` |
| 0.70 | `MoreMountains.Tools.MMAchievement.UnlockAchievement` | `public virtual void UnlockAchievement()` |
| 0.70 | `AM.OnPlayerVehicleLevelUp` | `public void OnPlayerVehicleLevelUp()` |
| 0.70 | `GameStatisticsTracker.NotifyModuleLevel` | `public void NotifyModuleLevel(Module2 module)` |
| 0.70 | `MC.OnLevelUp()` | `public void OnLevelUp()` |
| 0.70 | `MC.OnLevelUp(int)` | `public void OnLevelUp(int displayedLevel)` |
| 0.70 | `MC.OnLevelUpClose` | `public void OnLevelUpClose(int chosenOption)` |
| 0.70 | `MC.OnVehicleLevelUp` | `public void OnVehicleLevelUp()` |
| 0.70 | `MC.OnVehicleLevelUpClose` | `public void OnVehicleLevelUpClose(int chosenOption)` |
| 0.70 | `ResetLever.OnLevelUp` | `public void OnLevelUp()` |
| 0.69 | `GameStatisticsTracker.SubscribePauseCheckpoint` | `private void SubscribePauseCheckpoint()` |
| 0.69 | `GameStatisticsTracker.UnsubscribePauseCheckpoint` | `private void UnsubscribePauseCheckpoint()` |
| 0.69 | `WaveSpawner.CompareWaveSpawnTimes` | `private static int CompareWaveSpawnTimes(EnemyWave left, EnemyWave right)` |
| 0.68 | `AgentVehicle.ApplySpawnSpeedMultiplier` | `public override void ApplySpawnSpeedMultiplier(float multiplier)` |
| 0.68 | `Biome.OnBiomeWin` | `private void OnBiomeWin()` |
| 0.68 | `DJCaptain.HandleStartRound` | `private void HandleStartRound()` |
| 0.68 | `DieterTheDrunk.HandleStartRound` | `private void HandleStartRound()` |
| 0.68 | `Duelist.HandleStartRound` | `private void HandleStartRound()` |
| 0.68 | `Empress.HandleStartRound` | `private void HandleStartRound()` |
| 0.68 | `KapitalistusMaximus.HandleStartRound` | `private void HandleStartRound()` |
| 0.68 | `Lumberjack.HandleStartRound` | `private void HandleStartRound()` |
| 0.68 | `PatchyThePirate.HandleStartRound` | `private void HandleStartRound()` |
| 0.68 | `RacerRuth.HandleStartRound` | `private void HandleStartRound()` |
| 0.68 | `Tankbert.HandleStartRound` | `private void HandleStartRound()` |
| 0.68 | `TheCount.HandleStartRound` | `private void HandleStartRound()` |
| 0.68 | `TheHuntress.HandleStartRound` | `private void HandleStartRound()` |
| 0.68 | `TimeWitch.HandleStartRound` | `private void HandleStartRound()` |
| 0.67 | `Heathen.SteamworksIntegration.SteamLeaderboardUpload.UploadScore(int)` | `public void UploadScore(int value)` |
| 0.67 | `Heathen.SteamworksIntegration.SteamLeaderboardUpload.UploadScore(string)` | `public void UploadScore(string value)` |
| 0.67 | `UnityEngine.ResourceManagement.AsyncOperations.GroupOperation.CompleteIfDependenciesComplete` | `private void CompleteIfDependenciesComplete()` |
| 0.67 | `BossHealthReduction.OnBossSpawnSequenceCompleted` | `private void OnBossSpawnSequenceCompleted(Agent boss)` |
| 0.67 | `CameraRig.PlayBossSpawnBodyShake` | `private void PlayBossSpawnBodyShake()` |
| 0.67 | `Module2_SideFlamethrower.CompleteActiveAbility` | `private void CompleteActiveAbility()` |
| 0.67 | `SaveLoad.CompleteLoadWithLocalBackupMerge` | `private void CompleteLoadWithLocalBackupMerge(SaveGame primarySave, bool forceRewritePrimary)` |
| 0.66 | `CameraRig.MoveBossSpawnCamera` | `private IEnumerator MoveBossSpawnCamera(Vector3 startPosition, Vector3 targetPosition, float startSize, float targetSize, float duration, float liftHeight, AnimationCurve movementCurve)` |
| ... | 382 more | |

## signal (37)

| score | id | signature |
|---|---|---|
| 0.45 | `AgentVehicle.onSitDown` | (UnityEvent field) |
| 0.45 | `AgentVehicle.onStandUp` | (UnityEvent field) |
| 0.45 | `ArtifactOption.onSubmit` | (UnityEvent field) |
| 0.45 | `BiomeLock.onOpen` | (UnityEvent field) |
| 0.45 | `BossKanoningen.onBroadsidePhaseStart` | (UnityEvent field) |
| 0.45 | `BossKanoningen.onBroadsideSalvo` | (UnityEvent field) |
| 0.45 | `BossKanoningen.onNormalPhaseStart` | (UnityEvent field) |
| 0.45 | `BossKanoningen.onPhaseGapStart` | (UnityEvent field) |
| 0.45 | `CreditsScroller.onback` | (UnityEvent field) |
| 0.45 | `DoAfterDelay.actionToDo` | (UnityEvent field) |
| 0.45 | `DoOnDisable.actionToDo` | (UnityEvent field) |
| 0.45 | `EnableDisableEvents.onDisable` | (UnityEvent field) |
| 0.45 | `EnableDisableEvents.onEnable` | (UnityEvent field) |
| 0.45 | `EventCompound.eventA` | (UnityEvent field) |
| 0.45 | `EventCompound.eventB` | (UnityEvent field) |
| 0.45 | `GM.onGameOver` | (UnityEvent field) |
| 0.45 | `InfoBox.doOnAnyInput` | (UnityEvent field) |
| 0.45 | `LeaderboardStandaloneManager.friendsButton` | (UnityEvent field) |
| 0.45 | `LeaderboardStandaloneManager.globalButton` | (UnityEvent field) |
| 0.45 | `Loadout.goAction` | (UnityEvent field) |
| 0.45 | `Loadout.onRandomLoadout` | (UnityEvent field) |
| 0.45 | `LoadoutOption.onApply` | (UnityEvent field) |
| 0.45 | `LoadoutOption.onDeselect` | (UnityEvent field) |
| 0.45 | `LoadoutOption.onOtherApplied` | (UnityEvent field) |
| 0.45 | `MainMenuKeyWindow.keyFound` | (UnityEvent field) |
| 0.45 | `MapGenerator.onMapGenerated` | (UnityEvent field) |
| 0.45 | `ModuleUpgradeOption.onSubmit` | (UnityEvent field) |
| 0.45 | `NewModuleOption.onSubmit` | (UnityEvent field) |
| 0.45 | `OnKeyboardGamepad.onChangeToGamepad` | (UnityEvent field) |
| 0.45 | `OnKeyboardGamepad.onChangeToKeyboard` | (UnityEvent field) |
| 0.45 | `OnPressStart.onStart` | (UnityEvent field) |
| 0.45 | `PhoenixFeather.onActivate` | (UnityEvent field) |
| 0.45 | `RerollEnabler.onReroll` | (UnityEvent field) |
| 0.45 | `Selector.additionalEvent` | (UnityEvent field) |
| 0.45 | `Sparrow.BugTracking.UIDebugMenu.m_OnSendEvent` | (UnityEvent field) |
| 0.45 | `SteamdeckKeyboardUtility.onDismiss` | (UnityEvent field) |
| 0.45 | `VehicleUpgradeOption.onSubmit` | (UnityEvent field) |

## status (37)

| score | id | signature |
|---|---|---|
| 0.86 | `Agent.OnBurn(float)` | `public virtual void OnBurn(float duration)` |
| 0.86 | `Agent.OnBurn(float,bool)` | `public virtual void OnBurn(float duration, bool suppressArtifactKillEffects)` |
| 0.86 | `VM.OnBurn` | `public virtual void OnBurn(float duration)` |
| 0.80 | `Agent.OnStunEnd` | `public virtual void OnStunEnd()` |
| 0.80 | `VM.OnStunEnd` | `public virtual void OnStunEnd()` |
| 0.75 | `MoreMountains.Feedbacks.MMTimeManager.OnMMFreezeFrameEvent` | `public virtual void OnMMFreezeFrameEvent(float duration)` |
| 0.74 | `Agent.OnBurnEnd` | `public virtual void OnBurnEnd()` |
| 0.74 | `VM.OnBurnEnd` | `public virtual void OnBurnEnd()` |
| 0.73 | `Agent.OnFearEnd` | `public virtual void OnFearEnd()` |
| 0.73 | `Agent.OnSlowEnd` | `public virtual void OnSlowEnd()` |
| 0.73 | `VM.OnFearEnd` | `public virtual void OnFearEnd()` |
| 0.73 | `VM.OnSlowEnd` | `public virtual void OnSlowEnd()` |
| 0.72 | `FlameZone.TryRefreshAgentBurn` | `private void TryRefreshAgentBurn(Agent agent, bool force)` |
| 0.72 | `FlameZone.TryRefreshPlayerBurn` | `private void TryRefreshPlayerBurn(bool force)` |
| 0.68 | `AgentUnit.OnFearEnd` | `public override void OnFearEnd()` |
| 0.68 | `AgentVehicle.OnFearEnd` | `public override void OnFearEnd()` |
| 0.68 | `AgentVehicle.OnSlowEnd` | `public override void OnSlowEnd()` |
| 0.67 | `VM.OnEnterSlow` | `private void OnEnterSlow()` |
| 0.67 | `VM.OnExitSlow` | `private void OnExitSlow()` |
| 0.66 | `BossCannonPhaseController.WaitFrozen` | `private IEnumerator WaitFrozen(float duration)` |
| 0.64 | `Viewport.ResolveAndFreezePreviewIk` | `private void ResolveAndFreezePreviewIk(GameObject target)` |
| 0.61 | `Agent.StunProcess` | `private IEnumerator StunProcess()` |
| 0.61 | `VM.StunProcess` | `private IEnumerator StunProcess()` |
| 0.60 | `Agent.BuffExpiring` | `public IEnumerator BuffExpiring(Buff buff)` |
| 0.60 | `VM.BuffExpiring` | `public IEnumerator BuffExpiring(Buff buff)` |
| 0.59 | `BossCannonPhaseController.KeepBossFrozen` | `private void KeepBossFrozen()` |
| 0.55 | `Module2_SideFlamethrower.CalculatePassiveBurnDuration` | `private float CalculatePassiveBurnDuration()` |
| 0.55 | `System.Runtime.Remoting.Contexts.Context.Freeze` | `public virtual void Freeze()` |
| 0.54 | `Agent.SlowProcess` | `private IEnumerator SlowProcess()` |
| 0.54 | `VM.SlowProcess` | `private IEnumerator SlowProcess()` |
| 0.52 | `MoreMountains.Tools.MMRagdoller.ForceRigidbodiesToSleep` | `public virtual void ForceRigidbodiesToSleep()` |
| 0.49 | `MoreMountains.Tools.MMGhostCamera.ToggleSlowMotion` | `protected virtual void ToggleSlowMotion()` |
| 0.47 | `UnityEngine.Rigidbody.Sleep` | `public void Sleep()` |
| 0.44 | `MoreMountains.Feedbacks.MMTimeManager.TestButtonToSlowDownTime` | `protected virtual void TestButtonToSlowDownTime()` |
| 0.44 | `System.Xml.XmlTextReaderImpl.ParseAttributeValueSlow` | `private void ParseAttributeValueSlow(int curPos, char quoteChar, XmlTextReaderImpl.NodeData attr)` |
| 0.42 | `Internal.Runtime.Augments.RuntimeThread.Sleep` | `public static void Sleep(int millisecondsTimeout)` |
| 0.42 | `System.Threading.Thread.Sleep` | `public static void Sleep(int millisecondsTimeout)` |

## ui (345)

| score | id | signature |
|---|---|---|
| 0.90 | `GM.EnterPauseMenu` | `public void EnterPauseMenu()` |
| 0.90 | `GM.ExitPauseMenu` | `public void ExitPauseMenu()` |
| 0.78 | `ArtifactOption.OnPointerClick` | `public void OnPointerClick(PointerEventData eventData)` |
| 0.78 | `DropdownSample.OnButtonClick` | `public void OnButtonClick()` |
| 0.78 | `ModuleUpgradeOption.OnPointerClick` | `public void OnPointerClick(PointerEventData eventData)` |
| 0.78 | `NewModuleOption.OnPointerClick` | `public void OnPointerClick(PointerEventData eventData)` |
| 0.78 | `SplittableLayout.OnPointerClick` | `public void OnPointerClick(PointerEventData eventData)` |
| 0.78 | `TMPro.Examples.TMP_TextSelector_B.OnPointerClick` | `public void OnPointerClick(PointerEventData eventData)` |
| 0.78 | `VehicleUpgradeOption.OnPointerClick` | `public void OnPointerClick(PointerEventData eventData)` |
| 0.73 | `ArtifactOption.OnHoverEnd` | `public void OnHoverEnd()` |
| 0.73 | `ArtifactOption.OnHoverStart` | `public void OnHoverStart()` |
| 0.73 | `ArtifactOptionHoverHandler.OnOptionHoverEnter` | `public void OnOptionHoverEnter(ArtifactOption hoveredOption)` |
| 0.73 | `ArtifactOptionHoverHandler.OnOptionHoverExit` | `public void OnOptionHoverExit(ArtifactOption exitedOption)` |
| 0.73 | `HealInsteadOfUpgrade.OnHoverEnd` | `public void OnHoverEnd()` |
| 0.73 | `HealInsteadOfUpgrade.OnHoverStart` | `public void OnHoverStart()` |
| 0.73 | `ModuleUpgradeOption.OnHoverEnd` | `public void OnHoverEnd()` |
| 0.73 | `ModuleUpgradeOption.OnHoverStart` | `public void OnHoverStart()` |
| 0.73 | `NewModuleOption.OnHoverEnd` | `public void OnHoverEnd()` |
| 0.73 | `NewModuleOption.OnHoverStart` | `public void OnHoverStart()` |
| 0.73 | `NewModuleOptionHoverHandler.OnOptionHoverEnter` | `public void OnOptionHoverEnter(NewModuleOption hoveredOption)` |
| 0.73 | `NewModuleOptionHoverHandler.OnOptionHoverExit` | `public void OnOptionHoverExit(NewModuleOption exitedOption)` |
| 0.73 | `RerollButton.OnHoverStart` | `public void OnHoverStart()` |
| 0.73 | `UpgradeScreenHoverHandler.OnTargetHoverEnter` | `public void OnTargetHoverEnter(Component hoveredTarget)` |
| 0.73 | `UpgradeScreenHoverHandler.OnTargetHoverExit` | `public void OnTargetHoverExit(Component exitedTarget)` |
| 0.73 | `UpgradeSelectionButton.OnHoverEnd` | `public void OnHoverEnd()` |
| 0.73 | `UpgradeSelectionButton.OnHoverStart` | `public void OnHoverStart()` |
| 0.73 | `VehicleUpgradeOption.OnHoverEnd` | `public void OnHoverEnd()` |
| 0.73 | `VehicleUpgradeOption.OnHoverStart` | `public void OnHoverStart()` |
| 0.73 | `VehicleUpgradeScreenHoverHandler.OnOptionHoverEnter` | `public void OnOptionHoverEnter(VehicleUpgradeOption hoveredOption)` |
| 0.73 | `VehicleUpgradeScreenHoverHandler.OnOptionHoverExit` | `public void OnOptionHoverExit(VehicleUpgradeOption exitedOption)` |
| 0.73 | `Viewport.OnHoverStart` | `public void OnHoverStart()` |
| 0.72 | `CameraRig.BeginBossSpawnFocusPause` | `private void BeginBossSpawnFocusPause()` |
| 0.70 | `GM.EnterGeneralUpgradeMenu` | `public void EnterGeneralUpgradeMenu()` |
| 0.70 | `GM.EnterMainMenu` | `public void EnterMainMenu()` |
| 0.70 | `GM.ExitGenericUpgradeMenu` | `public void ExitGenericUpgradeMenu()` |
| 0.70 | `GM.ExitMainMenu` | `public void ExitMainMenu()` |
| 0.70 | `OverworldManager.LoadStartMenu` | `public void LoadStartMenu()` |
| 0.70 | `SpiderLegController2.PauseForStatsScreen` | `public void PauseForStatsScreen()` |
| 0.70 | `VM.BoostCheckAfterExitMenu` | `public void BoostCheckAfterExitMenu()` |
| 0.68 | `ArtifactOption.OnSelect` | `public void OnSelect(BaseEventData eventData)` |
| 0.68 | `EPOOutline.Demo.InteractableObject.OnPointerClick` | `public void OnPointerClick(PointerEventData eventData)` |
| 0.68 | `EasyUI.Tabs.TabsUI.OnTabButtonClicked` | `public void OnTabButtonClicked(int tabIndex)` |
| 0.68 | `HapticButton.OnSelect` | `public void OnSelect(BaseEventData eventData)` |
| 0.68 | `Heathen.SteamworksIntegration.SteamUserDataEvents.OnPointerClick` | `public void OnPointerClick(PointerEventData eventData)` |
| 0.68 | `HighlightAnimation.OnHoverGlimmerAnim` | `public IEnumerator OnHoverGlimmerAnim()` |
| 0.68 | `HighlightAnimation.OnHoverGlimmerAnimExit` | `public IEnumerator OnHoverGlimmerAnimExit()` |
| 0.68 | `LeaderboardInteractionFeedback.PlayTabFeedback` | `public void PlayTabFeedback()` |
| 0.68 | `LoadoutOption.OnSelect` | `public void OnSelect(BaseEventData eventData)` |
| 0.68 | `MenuButtonVisual.OnSelect` | `public void OnSelect(BaseEventData eventData)` |
| 0.68 | `ModuleUpgradeOption.OnSelect` | `public void OnSelect(BaseEventData eventData)` |
| 0.68 | `MoreMountains.Feedbacks.DemoButton.OnClickEvent` | `public void OnClickEvent()` |
| 0.68 | `MoreMountains.Tools.MMOnPointer.OnPointerClick` | `public void OnPointerClick(PointerEventData eventData)` |
| 0.68 | `NewModuleOption.OnSelect` | `public void OnSelect(BaseEventData eventData)` |
| 0.68 | `Selector.DoSelect` | `public void DoSelect()` |
| 0.68 | `TMPro.TMP_ScrollbarEventHandler.OnPointerClick` | `public void OnPointerClick(PointerEventData eventData)` |
| 0.68 | `TabButtonUI.OnTabButtonDeselect` | `public void OnTabButtonDeselect()` |
| 0.68 | `TabButtonUI.OnTabButtonPressed` | `public void OnTabButtonPressed()` |
| 0.68 | `UnityEngine.EventSystems.EventTrigger.OnPointerClick` | `public virtual void OnPointerClick(PointerEventData eventData)` |
| 0.68 | `VehicleUpgradeOption.OnSelect` | `public void OnSelect(BaseEventData eventData)` |
| 0.67 | `ArtifactOption.PlayHoverSoundSafely` | `private void PlayHoverSoundSafely()` |
| ... | 285 more | |

