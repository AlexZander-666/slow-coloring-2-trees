import Slow39.Shapes
namespace Slow39.Local
/- These tempting contiguous labels would put vertex 5 on the wrong arm. -/
theorem old_arm_fail : ¬part 12 twin12 244 2 0 3 := by decide +kernel
theorem old_cross : arc twin12 5 3 = true := by decide +kernel
theorem correct_arm : part 12 twin12 468 2 0 3 := by decide +kernel
theorem correct_other : part 12 twin12 3624 3 0 2 := by decide +kernel
theorem tight_group : ¬ears 12 seven12 4048 0 2 8 := by decide +kernel
theorem tight_group_seven : ears 12 seven12 4048 0 2 7 := by decide +kernel
#print axioms untouchedArm
#print axioms sevenWide
#print axioms eightWide
#print axioms bookPlain
end Slow39.Local
