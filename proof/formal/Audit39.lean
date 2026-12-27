import Task39
import Slow39.Check
import Slow39.CertTest
import Slow39.ShapeTest

#print Slow39.Two
#print Slow39.Legal
#print Slow39.Free
#print Slow39.marks
#print Slow39.replies
#print Slow39.tri
#print Slow39.tau
#print Slow39.bound
#print Slow39.need
#print Slow39.Book
#print Slow39.Question
#print Slow39.Baseline
#print Slow39.GameValue
#print Slow39.star
#print Slow39.Small
#print Slow39.Remnant
#print Slow39.Local.Labelled
#print Slow39.Local.Cert
#print Slow39.Local.Works
#print Slow39.Local.Target
#check @Slow39.tri_zero
#print axioms Slow39.tri_zero
#check @Slow39.tri_succ
#print axioms Slow39.tri_succ
#check @Slow39.tri_ge
#print axioms Slow39.tri_ge
#check @Slow39.tri_strict
#print axioms Slow39.tri_strict
#check @Slow39.tri_tau
#print axioms Slow39.tri_tau
#check @Slow39.le_tau
#print axioms Slow39.le_tau
#check @Slow39.lt_tri
#print axioms Slow39.lt_tri
#check @Slow39.tau_mono
#print axioms Slow39.tau_mono
#check @Slow39.tau_exact
#print axioms Slow39.tau_exact
#check @Slow39.need
#print axioms Slow39.need
#check @Slow39.need_step
#print axioms Slow39.need_step
#check @Slow39.need_floor
#print axioms Slow39.need_floor
#check @Slow39.off_triangle
#print axioms Slow39.off_triangle
#check @Slow39.need_mono
#print axioms Slow39.need_mono
#check @Slow39.singleOK
#print axioms Slow39.singleOK
#check @Slow39.doubleOK
#print axioms Slow39.doubleOK
#check @Slow39.endpoint
#print axioms Slow39.endpoint
#check @Slow39.markOK
#print axioms Slow39.markOK
#check @Slow39.exceptional
#print axioms Slow39.exceptional
#check @Slow39.covered
#print axioms Slow39.covered
#check @Slow39.decCovered
#print axioms Slow39.decCovered
#check @Slow39.smallPairs
#print axioms Slow39.smallPairs
#check @Slow39.OnEdge.swap
#print axioms Slow39.OnEdge.swap
#check @Slow39.group
#print axioms Slow39.group
#check @Slow39.mem_group
#print axioms Slow39.mem_group
#check @Slow39.group_small
#print axioms Slow39.group_small
#check @Slow39.threeCover
#print axioms Slow39.threeCover
#check @Slow39.frameSize
#print axioms Slow39.frameSize
#check @Slow39.splitTips
#print axioms Slow39.splitTips
#check @Slow39.chooseSide
#print axioms Slow39.chooseSide
#check @Slow39.tipUpper
#print axioms Slow39.tipUpper
#check @Slow39.Ends
#print axioms Slow39.Ends
#check @Slow39.Ends.flip
#print axioms Slow39.Ends.flip
#check @Slow39.Ends.vin
#print axioms Slow39.Ends.vin
#check @Slow39.Ends.sub
#print axioms Slow39.Ends.sub
#check @Slow39.Ends.dis
#print axioms Slow39.Ends.dis
#check @Slow39.Ends.rest
#print axioms Slow39.Ends.rest
#check @Slow39.Ends.remain
#print axioms Slow39.Ends.remain
#check @Slow39.Ends.secondSub
#print axioms Slow39.Ends.secondSub
#check @Slow39.Ends.minus
#print axioms Slow39.Ends.minus
#check @Slow39.Ends.subBoth
#print axioms Slow39.Ends.subBoth
#check @Slow39.makeEnds
#print axioms Slow39.makeEnds
#check @Slow39.Attached
#print axioms Slow39.Attached
#check @Slow39.Canopy.recover
#print axioms Slow39.Canopy.recover
#check @Slow39.Ends.restore
#print axioms Slow39.Ends.restore
#check @Slow39.Ends.restoreOther
#print axioms Slow39.Ends.restoreOther
#check @Slow39.Attached.pieces
#print axioms Slow39.Attached.pieces
#check @Slow39.Attached.vin
#print axioms Slow39.Attached.vin
#check @Slow39.Attached.aux
#print axioms Slow39.Attached.aux
#check @Slow39.Attached.sizes
#print axioms Slow39.Attached.sizes
#check @Slow39.Attached.va
#print axioms Slow39.Attached.va
#check @Slow39.Attached.vb
#print axioms Slow39.Attached.vb
#check @Slow39.Attached.strong
#print axioms Slow39.Attached.strong
#check @Slow39.Attached.built
#print axioms Slow39.Attached.built
#check @Slow39.Attached.avoid
#print axioms Slow39.Attached.avoid
#check @Slow39.Attached.fixed
#print axioms Slow39.Attached.fixed
#check @Slow39.eraseOne
#print axioms Slow39.eraseOne
#check @Slow39.Attached.retains
#print axioms Slow39.Attached.retains
#check @Slow39.Plain
#print axioms Slow39.Plain
#check @Slow39.Attached.nonPlain
#print axioms Slow39.Attached.nonPlain
#check @Slow39.star
#print axioms Slow39.star
#check @Slow39.star_is_book
#print axioms Slow39.star_is_book
#check @Slow39.attained
#print axioms Slow39.attained
#check @Slow39.minimum
#print axioms Slow39.minimum
#check @Slow39.task39
#print axioms Slow39.task39
#check @Slow39.peelPack
#print axioms Slow39.peelPack
#check @Slow39.Ends.peel
#print axioms Slow39.Ends.peel
#check @Slow39.Ends.peelBoth
#print axioms Slow39.Ends.peelBoth
#check @Slow39.Ends.firstInd
#print axioms Slow39.Ends.firstInd
#check @Slow39.Ends.single
#print axioms Slow39.Ends.single
#check @Slow39.Ends.doubled
#print axioms Slow39.Ends.doubled
#check @Slow39.erasePack
#print axioms Slow39.erasePack
#check @Slow39.Ends.afterSide
#print axioms Slow39.Ends.afterSide
#check @Slow39.Ends.marked
#print axioms Slow39.Ends.marked
#check @Slow39.Remnant
#print axioms Slow39.Remnant
#check @Slow39.mainStep
#print axioms Slow39.mainStep
#check @Slow39.Two.previous
#print axioms Slow39.Two.previous
#check @Slow39.Small
#print axioms Slow39.Small
#check @Slow39.lowerStep
#print axioms Slow39.lowerStep
#check @Slow39.lowerAll
#print axioms Slow39.lowerAll
#check @Slow39.fromSmall
#print axioms Slow39.fromSmall
#check @Slow39.Canopy
#print axioms Slow39.Canopy
#check @Slow39.Canopy.fill
#print axioms Slow39.Canopy.fill
#check @Slow39.Canopy.shrink
#print axioms Slow39.Canopy.shrink
#check @Slow39.tipsAt
#print axioms Slow39.tipsAt
#check @Slow39.mem_tips
#print axioms Slow39.mem_tips
#check @Slow39.Two.frame
#print axioms Slow39.Two.frame
#check @Slow39.Canopy.upkeep
#print axioms Slow39.Canopy.upkeep
#check @Slow39.tuft
#print axioms Slow39.tuft
#check @Slow39.mem_tuft
#print axioms Slow39.mem_tuft
#check @Slow39.Canopy.cut
#print axioms Slow39.Canopy.cut
#check @Slow39.Canopy.cut₂
#print axioms Slow39.Canopy.cut₂
#check @Slow39.Canopy.token
#print axioms Slow39.Canopy.token
#check @Slow39.Canopy.indep
#print axioms Slow39.Canopy.indep
#check @Slow39.Canopy.endpoints
#print axioms Slow39.Canopy.endpoints
#check @Slow39.Canopy.tuftSub
#print axioms Slow39.Canopy.tuftSub
#check @Slow39.tuftSize
#print axioms Slow39.tuftSize
#check @Slow39.tuftValue
#print axioms Slow39.tuftValue
#check @Slow39.highSingle
#print axioms Slow39.highSingle
#check @Slow39.allPairs
#print axioms Slow39.allPairs
#check @Slow39.critical
#print axioms Slow39.critical
#check @Slow39.peelBound
#print axioms Slow39.peelBound
#check @Slow39.trianglePigeonhole
#print axioms Slow39.trianglePigeonhole
#check @Slow39.Local.GoodReplies
#print axioms Slow39.Local.GoodReplies
#check @Slow39.Local.closeAnswers
#print axioms Slow39.Local.closeAnswers
#check @Slow39.Local.oneLess
#print axioms Slow39.Local.oneLess
#check @Slow39.Local.divideAnswers
#print axioms Slow39.Local.divideAnswers
#check @Slow39.Local.incl
#print axioms Slow39.Local.incl
#check @Slow39.Local.pair
#print axioms Slow39.Local.pair
#check @Slow39.Local.Labelled.included
#print axioms Slow39.Local.Labelled.included
#check @Slow39.Local.Labelled.paired
#print axioms Slow39.Local.Labelled.paired
#check @Slow39.Local.twoCredit
#print axioms Slow39.Local.twoCredit
#check @Slow39.Local.threeCredit
#print axioms Slow39.Local.threeCredit
#check @Slow39.Local.Cert
#print axioms Slow39.Local.Cert
#check @Slow39.Local.Cert.chk
#print axioms Slow39.Local.Cert.chk
#check @Slow39.Local.Meaning
#print axioms Slow39.Local.Meaning
#check @Slow39.Local.Cert.sound
#print axioms Slow39.Local.Cert.sound
#check @Slow39.Local.verify
#print axioms Slow39.Local.verify
#check @Slow39.Local.line3
#print axioms Slow39.Local.line3
#check @Slow39.Local.filled
#print axioms Slow39.Local.filled
#check @Slow39.Local.bothAsEdge
#print axioms Slow39.Local.bothAsEdge
#check @Slow39.Local.oneEdge
#print axioms Slow39.Local.oneEdge
#check @Slow39.Local.abc
#print axioms Slow39.Local.abc
#check @Slow39.Local.positive_line
#print axioms Slow39.Local.positive_line
#check @Slow39.Local.joint_reject
#print axioms Slow39.Local.joint_reject
#check @Slow39.Local.hub_change
#print axioms Slow39.Local.hub_change
#check @Slow39.Local.valid_triangle
#print axioms Slow39.Local.valid_triangle
#check @Slow39.Local.invalid_triangle
#print axioms Slow39.Local.invalid_triangle
#check @Slow39.Local.excessive
#print axioms Slow39.Local.excessive
#check @Slow39.Local.low_replay
#print axioms Slow39.Local.low_replay
#check @Slow39.path_test
#print axioms Slow39.path_test
#check @Slow39.Linked
#print axioms Slow39.Linked
#check @Slow39.Linked.ne
#print axioms Slow39.Linked.ne
#check @Slow39.Linked.spread
#print axioms Slow39.Linked.spread
#check @Slow39.Cluster
#print axioms Slow39.Cluster
#check @Slow39.makeCluster
#print axioms Slow39.makeCluster
#check @Slow39.clusterRoot
#print axioms Slow39.clusterRoot
#check @Slow39.clusterStep
#print axioms Slow39.clusterStep
#check @Slow39.Linked.cluster
#print axioms Slow39.Linked.cluster
#check @Slow39.Cluster.absent
#print axioms Slow39.Cluster.absent
#check @Slow39.Cluster.big
#print axioms Slow39.Cluster.big
#check @Slow39.Cluster.small
#print axioms Slow39.Cluster.small
#check @Slow39.Linked.lower
#print axioms Slow39.Linked.lower
#check @Slow39.Two.linked
#print axioms Slow39.Two.linked
#check @Slow39.Two.oneDown
#print axioms Slow39.Two.oneDown
#check @Slow39.Attached.recoverScore
#print axioms Slow39.Attached.recoverScore
#check @Slow39.Attached.qScore
#print axioms Slow39.Attached.qScore
#check @Slow39.Attached.score12
#print axioms Slow39.Attached.score12
#check @Slow39.Ends.five
#print axioms Slow39.Ends.five
#check @Slow39.Ends.twoTwo
#print axioms Slow39.Ends.twoTwo
#check @Slow39.remnantDone
#print axioms Slow39.remnantDone
#check @Slow39.all_orders
#print axioms Slow39.all_orders
#check @Slow39.ireland_second
#print axioms Slow39.ireland_second
#check @Slow39.result
#print axioms Slow39.result
#check @Slow39.force
#print axioms Slow39.force
#check @Slow39.defend
#print axioms Slow39.defend
#check @Slow39.score_empty
#print axioms Slow39.score_empty
#check @Slow39.score_card
#print axioms Slow39.score_card
#check @Slow39.opening
#print axioms Slow39.opening
#check @Slow39.mono_score
#print axioms Slow39.mono_score
#check @Slow39.sub_score
#print axioms Slow39.sub_score
#check @Slow39.extra
#print axioms Slow39.extra
#check @Slow39.score_eq
#print axioms Slow39.score_eq
#check @Slow39.extra_empty
#print axioms Slow39.extra_empty
#check @Slow39.push
#print axioms Slow39.push
#check @Slow39.extra_mono
#print axioms Slow39.extra_mono
#check @Slow39.pack
#print axioms Slow39.pack
#check @Slow39.cap
#print axioms Slow39.cap
#check @Slow39.Fan
#print axioms Slow39.Fan
#check @Slow39.Fan.sub
#print axioms Slow39.Fan.sub
#check @Slow39.Free.sub
#print axioms Slow39.Free.sub
#check @Slow39.Fan.choices
#print axioms Slow39.Fan.choices
#check @Slow39.bonus
#print axioms Slow39.bonus
#check @Slow39.stepCenter
#print axioms Slow39.stepCenter
#check @Slow39.stepLeaves
#print axioms Slow39.stepLeaves
#check @Slow39.crossed
#print axioms Slow39.crossed
#check @Slow39.Fan.center_rem
#print axioms Slow39.Fan.center_rem
#check @Slow39.Fan.leaf_rem
#print axioms Slow39.Fan.leaf_rem
#check @Slow39.Fan.lower
#print axioms Slow39.Fan.lower
#check @Slow39.bonus_mono
#print axioms Slow39.bonus_mono
#check @Slow39.Fan.upper
#print axioms Slow39.Fan.upper
#check @Slow39.pairFan
#print axioms Slow39.pairFan
#check @Slow39.oneFan
#print axioms Slow39.oneFan
#check @Slow39.spokes
#print axioms Slow39.spokes
#check @Slow39.fan_two
#print axioms Slow39.fan_two
#check @Slow39.book_eq
#print axioms Slow39.book_eq
#check @Slow39.star_baseline
#print axioms Slow39.star_baseline
#check @Slow39.Local.pos
#print axioms Slow39.Local.pos
#check @Slow39.Local.arc
#print axioms Slow39.Local.arc
#check @Slow39.Local.extend
#print axioms Slow39.Local.extend
#check @Slow39.Local.arc_swap
#print axioms Slow39.Local.arc_swap
#check @Slow39.Local.arc_small
#print axioms Slow39.Local.arc_small
#check @Slow39.Local.extend_old
#print axioms Slow39.Local.extend_old
#check @Slow39.Local.extend_new
#print axioms Slow39.Local.extend_new
#check @Slow39.Local.Labelled
#print axioms Slow39.Local.Labelled
#check @Slow39.Local.Fits
#print axioms Slow39.Local.Fits
#check @Slow39.Local.Labelled.size
#print axioms Slow39.Local.Labelled.size
#check @Slow39.Local.labelBase
#print axioms Slow39.Local.labelBase
#check @Slow39.Local.splice
#print axioms Slow39.Local.splice
#check @Slow39.Local.Labelled.add
#print axioms Slow39.Local.Labelled.add
#check @Slow39.Local.w2_0
#print axioms Slow39.Local.w2_0
#check @Slow39.Local.w3_0
#print axioms Slow39.Local.w3_0
#check @Slow39.Local.w4_0
#print axioms Slow39.Local.w4_0
#check @Slow39.Local.w5_0
#print axioms Slow39.Local.w5_0
#check @Slow39.Local.w5_1
#print axioms Slow39.Local.w5_1
#check @Slow39.Local.w6_0
#print axioms Slow39.Local.w6_0
#check @Slow39.Local.w6_1
#print axioms Slow39.Local.w6_1
#check @Slow39.Local.w6_2
#print axioms Slow39.Local.w6_2
#check @Slow39.Local.w6_3
#print axioms Slow39.Local.w6_3
#check @Slow39.Local.w6_4
#print axioms Slow39.Local.w6_4
#check @Slow39.Local.w7_0
#print axioms Slow39.Local.w7_0
#check @Slow39.Local.w7_1
#print axioms Slow39.Local.w7_1
#check @Slow39.Local.w7_2
#print axioms Slow39.Local.w7_2
#check @Slow39.Local.w7_3
#print axioms Slow39.Local.w7_3
#check @Slow39.Local.w7_4
#print axioms Slow39.Local.w7_4
#check @Slow39.Local.w7_5
#print axioms Slow39.Local.w7_5
#check @Slow39.Local.w7_6
#print axioms Slow39.Local.w7_6
#check @Slow39.Local.w7_7
#print axioms Slow39.Local.w7_7
#check @Slow39.Local.w7_8
#print axioms Slow39.Local.w7_8
#check @Slow39.Local.w7_9
#print axioms Slow39.Local.w7_9
#check @Slow39.Local.w7_10
#print axioms Slow39.Local.w7_10
#check @Slow39.Local.w7_11
#print axioms Slow39.Local.w7_11
#check @Slow39.Local.w8_0
#print axioms Slow39.Local.w8_0
#check @Slow39.Local.w8_1
#print axioms Slow39.Local.w8_1
#check @Slow39.Local.w8_2
#print axioms Slow39.Local.w8_2
#check @Slow39.Local.w8_3
#print axioms Slow39.Local.w8_3
#check @Slow39.Local.w8_4
#print axioms Slow39.Local.w8_4
#check @Slow39.Local.w8_5
#print axioms Slow39.Local.w8_5
#check @Slow39.Local.w8_6
#print axioms Slow39.Local.w8_6
#check @Slow39.Local.w8_7
#print axioms Slow39.Local.w8_7
#check @Slow39.Local.w8_8
#print axioms Slow39.Local.w8_8
#check @Slow39.Local.w8_9
#print axioms Slow39.Local.w8_9
#check @Slow39.Local.w8_10
#print axioms Slow39.Local.w8_10
#check @Slow39.Local.w8_11
#print axioms Slow39.Local.w8_11
#check @Slow39.Local.w8_12
#print axioms Slow39.Local.w8_12
#check @Slow39.Local.w8_13
#print axioms Slow39.Local.w8_13
#check @Slow39.Local.w8_14
#print axioms Slow39.Local.w8_14
#check @Slow39.Local.w8_15
#print axioms Slow39.Local.w8_15
#check @Slow39.Local.w8_16
#print axioms Slow39.Local.w8_16
#check @Slow39.Local.w8_17
#print axioms Slow39.Local.w8_17
#check @Slow39.Local.w8_18
#print axioms Slow39.Local.w8_18
#check @Slow39.Local.w8_19
#print axioms Slow39.Local.w8_19
#check @Slow39.Local.w8_20
#print axioms Slow39.Local.w8_20
#check @Slow39.Local.w8_21
#print axioms Slow39.Local.w8_21
#check @Slow39.Local.w8_22
#print axioms Slow39.Local.w8_22
#check @Slow39.Local.w8_23
#print axioms Slow39.Local.w8_23
#check @Slow39.Local.w8_24
#print axioms Slow39.Local.w8_24
#check @Slow39.Local.w8_25
#print axioms Slow39.Local.w8_25
#check @Slow39.Local.w8_26
#print axioms Slow39.Local.w8_26
#check @Slow39.Local.w8_27
#print axioms Slow39.Local.w8_27
#check @Slow39.Local.w8_28
#print axioms Slow39.Local.w8_28
#check @Slow39.Local.w8_29
#print axioms Slow39.Local.w8_29
#check @Slow39.Local.w8_30
#print axioms Slow39.Local.w8_30
#check @Slow39.Local.w8_31
#print axioms Slow39.Local.w8_31
#check @Slow39.Local.w8_32
#print axioms Slow39.Local.w8_32
#check @Slow39.Local.w8_33
#print axioms Slow39.Local.w8_33
#check @Slow39.Local.w8_34
#print axioms Slow39.Local.w8_34
#check @Slow39.Local.w8_35
#print axioms Slow39.Local.w8_35
#check @Slow39.Local.w8_36
#print axioms Slow39.Local.w8_36
#check @Slow39.Local.w8_37
#print axioms Slow39.Local.w8_37
#check @Slow39.Local.w8_38
#print axioms Slow39.Local.w8_38
#check @Slow39.Local.w9_0
#print axioms Slow39.Local.w9_0
#check @Slow39.Local.w9_1
#print axioms Slow39.Local.w9_1
#check @Slow39.Local.w9_2
#print axioms Slow39.Local.w9_2
#check @Slow39.Local.w9_3
#print axioms Slow39.Local.w9_3
#check @Slow39.Local.w9_4
#print axioms Slow39.Local.w9_4
#check @Slow39.Local.w9_5
#print axioms Slow39.Local.w9_5
#check @Slow39.Local.w9_6
#print axioms Slow39.Local.w9_6
#check @Slow39.Local.w9_7
#print axioms Slow39.Local.w9_7
#check @Slow39.Local.w9_8
#print axioms Slow39.Local.w9_8
#check @Slow39.Local.w9_9
#print axioms Slow39.Local.w9_9
#check @Slow39.Local.w9_10
#print axioms Slow39.Local.w9_10
#check @Slow39.Local.w9_11
#print axioms Slow39.Local.w9_11
#check @Slow39.Local.w9_12
#print axioms Slow39.Local.w9_12
#check @Slow39.Local.w9_13
#print axioms Slow39.Local.w9_13
#check @Slow39.Local.w9_14
#print axioms Slow39.Local.w9_14
#check @Slow39.Local.w9_15
#print axioms Slow39.Local.w9_15
#check @Slow39.Local.w9_16
#print axioms Slow39.Local.w9_16
#check @Slow39.Local.w9_17
#print axioms Slow39.Local.w9_17
#check @Slow39.Local.w9_18
#print axioms Slow39.Local.w9_18
#check @Slow39.Local.w9_19
#print axioms Slow39.Local.w9_19
#check @Slow39.Local.w9_20
#print axioms Slow39.Local.w9_20
#check @Slow39.Local.w9_21
#print axioms Slow39.Local.w9_21
#check @Slow39.Local.w9_22
#print axioms Slow39.Local.w9_22
#check @Slow39.Local.w9_23
#print axioms Slow39.Local.w9_23
#check @Slow39.Local.w9_24
#print axioms Slow39.Local.w9_24
#check @Slow39.Local.w9_25
#print axioms Slow39.Local.w9_25
#check @Slow39.Local.w9_26
#print axioms Slow39.Local.w9_26
#check @Slow39.Local.w9_27
#print axioms Slow39.Local.w9_27
#check @Slow39.Local.w9_28
#print axioms Slow39.Local.w9_28
#check @Slow39.Local.w9_29
#print axioms Slow39.Local.w9_29
#check @Slow39.Local.w9_30
#print axioms Slow39.Local.w9_30
#check @Slow39.Local.w9_31
#print axioms Slow39.Local.w9_31
#check @Slow39.Local.w9_32
#print axioms Slow39.Local.w9_32
#check @Slow39.Local.w9_33
#print axioms Slow39.Local.w9_33
#check @Slow39.Local.w9_34
#print axioms Slow39.Local.w9_34
#check @Slow39.Local.w9_35
#print axioms Slow39.Local.w9_35
#check @Slow39.Local.w9_36
#print axioms Slow39.Local.w9_36
#check @Slow39.Local.w9_37
#print axioms Slow39.Local.w9_37
#check @Slow39.Local.w9_38
#print axioms Slow39.Local.w9_38
#check @Slow39.Local.w9_39
#print axioms Slow39.Local.w9_39
#check @Slow39.Local.w9_40
#print axioms Slow39.Local.w9_40
#check @Slow39.Local.w9_41
#print axioms Slow39.Local.w9_41
#check @Slow39.Local.w9_42
#print axioms Slow39.Local.w9_42
#check @Slow39.Local.w9_43
#print axioms Slow39.Local.w9_43
#check @Slow39.Local.w9_44
#print axioms Slow39.Local.w9_44
#check @Slow39.Local.w9_45
#print axioms Slow39.Local.w9_45
#check @Slow39.Local.w9_46
#print axioms Slow39.Local.w9_46
#check @Slow39.Local.w9_47
#print axioms Slow39.Local.w9_47
#check @Slow39.Local.w9_48
#print axioms Slow39.Local.w9_48
#check @Slow39.Local.w9_49
#print axioms Slow39.Local.w9_49
#check @Slow39.Local.w9_50
#print axioms Slow39.Local.w9_50
#check @Slow39.Local.w9_51
#print axioms Slow39.Local.w9_51
#check @Slow39.Local.w9_52
#print axioms Slow39.Local.w9_52
#check @Slow39.Local.w9_53
#print axioms Slow39.Local.w9_53
#check @Slow39.Local.w9_54
#print axioms Slow39.Local.w9_54
#check @Slow39.Local.w9_55
#print axioms Slow39.Local.w9_55
#check @Slow39.Local.w9_56
#print axioms Slow39.Local.w9_56
#check @Slow39.Local.w9_57
#print axioms Slow39.Local.w9_57
#check @Slow39.Local.w9_58
#print axioms Slow39.Local.w9_58
#check @Slow39.Local.w9_59
#print axioms Slow39.Local.w9_59
#check @Slow39.Local.w9_60
#print axioms Slow39.Local.w9_60
#check @Slow39.Local.w9_61
#print axioms Slow39.Local.w9_61
#check @Slow39.Local.w9_62
#print axioms Slow39.Local.w9_62
#check @Slow39.Local.w9_63
#print axioms Slow39.Local.w9_63
#check @Slow39.Local.w9_64
#print axioms Slow39.Local.w9_64
#check @Slow39.Local.w9_65
#print axioms Slow39.Local.w9_65
#check @Slow39.Local.w9_66
#print axioms Slow39.Local.w9_66
#check @Slow39.Local.w9_67
#print axioms Slow39.Local.w9_67
#check @Slow39.Local.w9_68
#print axioms Slow39.Local.w9_68
#check @Slow39.Local.w9_69
#print axioms Slow39.Local.w9_69
#check @Slow39.Local.w9_70
#print axioms Slow39.Local.w9_70
#check @Slow39.Local.w9_71
#print axioms Slow39.Local.w9_71
#check @Slow39.Local.w9_72
#print axioms Slow39.Local.w9_72
#check @Slow39.Local.w9_73
#print axioms Slow39.Local.w9_73
#check @Slow39.Local.w9_74
#print axioms Slow39.Local.w9_74
#check @Slow39.Local.w9_75
#print axioms Slow39.Local.w9_75
#check @Slow39.Local.w9_76
#print axioms Slow39.Local.w9_76
#check @Slow39.Local.w9_77
#print axioms Slow39.Local.w9_77
#check @Slow39.Local.w9_78
#print axioms Slow39.Local.w9_78
#check @Slow39.Local.w9_79
#print axioms Slow39.Local.w9_79
#check @Slow39.Local.w9_80
#print axioms Slow39.Local.w9_80
#check @Slow39.Local.w9_81
#print axioms Slow39.Local.w9_81
#check @Slow39.Local.w9_82
#print axioms Slow39.Local.w9_82
#check @Slow39.Local.w9_83
#print axioms Slow39.Local.w9_83
#check @Slow39.Local.w9_84
#print axioms Slow39.Local.w9_84
#check @Slow39.Local.w9_85
#print axioms Slow39.Local.w9_85
#check @Slow39.Local.w9_86
#print axioms Slow39.Local.w9_86
#check @Slow39.Local.w9_87
#print axioms Slow39.Local.w9_87
#check @Slow39.Local.w9_88
#print axioms Slow39.Local.w9_88
#check @Slow39.Local.w9_89
#print axioms Slow39.Local.w9_89
#check @Slow39.Local.w9_90
#print axioms Slow39.Local.w9_90
#check @Slow39.Local.w9_91
#print axioms Slow39.Local.w9_91
#check @Slow39.Local.w9_92
#print axioms Slow39.Local.w9_92
#check @Slow39.Local.w9_93
#print axioms Slow39.Local.w9_93
#check @Slow39.Local.w9_94
#print axioms Slow39.Local.w9_94
#check @Slow39.Local.w9_95
#print axioms Slow39.Local.w9_95
#check @Slow39.Local.w9_96
#print axioms Slow39.Local.w9_96
#check @Slow39.Local.w9_97
#print axioms Slow39.Local.w9_97
#check @Slow39.Local.w9_98
#print axioms Slow39.Local.w9_98
#check @Slow39.Local.w9_99
#print axioms Slow39.Local.w9_99
#check @Slow39.Local.w9_100
#print axioms Slow39.Local.w9_100
#check @Slow39.Local.w9_101
#print axioms Slow39.Local.w9_101
#check @Slow39.Local.w9_102
#print axioms Slow39.Local.w9_102
#check @Slow39.Local.w9_103
#print axioms Slow39.Local.w9_103
#check @Slow39.Local.w9_104
#print axioms Slow39.Local.w9_104
#check @Slow39.Local.w9_105
#print axioms Slow39.Local.w9_105
#check @Slow39.Local.w9_106
#print axioms Slow39.Local.w9_106
#check @Slow39.Local.w9_107
#print axioms Slow39.Local.w9_107
#check @Slow39.Local.w9_108
#print axioms Slow39.Local.w9_108
#check @Slow39.Local.w9_109
#print axioms Slow39.Local.w9_109
#check @Slow39.Local.w9_110
#print axioms Slow39.Local.w9_110
#check @Slow39.Local.w9_111
#print axioms Slow39.Local.w9_111
#check @Slow39.Local.w9_112
#print axioms Slow39.Local.w9_112
#check @Slow39.Local.w9_113
#print axioms Slow39.Local.w9_113
#check @Slow39.Local.w9_114
#print axioms Slow39.Local.w9_114
#check @Slow39.Local.w9_115
#print axioms Slow39.Local.w9_115
#check @Slow39.Local.w9_116
#print axioms Slow39.Local.w9_116
#check @Slow39.Local.w9_117
#print axioms Slow39.Local.w9_117
#check @Slow39.Local.w9_118
#print axioms Slow39.Local.w9_118
#check @Slow39.Local.w9_119
#print axioms Slow39.Local.w9_119
#check @Slow39.Local.w9_120
#print axioms Slow39.Local.w9_120
#check @Slow39.Local.w9_121
#print axioms Slow39.Local.w9_121
#check @Slow39.Local.w9_122
#print axioms Slow39.Local.w9_122
#check @Slow39.Local.w9_123
#print axioms Slow39.Local.w9_123
#check @Slow39.Local.w9_124
#print axioms Slow39.Local.w9_124
#check @Slow39.Local.w9_125
#print axioms Slow39.Local.w9_125
#check @Slow39.Local.w9_126
#print axioms Slow39.Local.w9_126
#check @Slow39.Local.w9_127
#print axioms Slow39.Local.w9_127
#check @Slow39.Local.w9_128
#print axioms Slow39.Local.w9_128
#check @Slow39.Local.w9_129
#print axioms Slow39.Local.w9_129
#check @Slow39.Local.w9_130
#print axioms Slow39.Local.w9_130
#check @Slow39.Local.w9_131
#print axioms Slow39.Local.w9_131
#check @Slow39.Local.w9_132
#print axioms Slow39.Local.w9_132
#check @Slow39.Local.w9_133
#print axioms Slow39.Local.w9_133
#check @Slow39.Local.w9_134
#print axioms Slow39.Local.w9_134
#check @Slow39.Local.w9_135
#print axioms Slow39.Local.w9_135
#check @Slow39.Local.w10_0
#print axioms Slow39.Local.w10_0
#check @Slow39.Local.w10_1
#print axioms Slow39.Local.w10_1
#check @Slow39.Local.w10_2
#print axioms Slow39.Local.w10_2
#check @Slow39.Local.w10_3
#print axioms Slow39.Local.w10_3
#check @Slow39.Local.w10_4
#print axioms Slow39.Local.w10_4
#check @Slow39.Local.w10_5
#print axioms Slow39.Local.w10_5
#check @Slow39.Local.w10_6
#print axioms Slow39.Local.w10_6
#check @Slow39.Local.w10_7
#print axioms Slow39.Local.w10_7
#check @Slow39.Local.w10_8
#print axioms Slow39.Local.w10_8
#check @Slow39.Local.w10_9
#print axioms Slow39.Local.w10_9
#check @Slow39.Local.w10_10
#print axioms Slow39.Local.w10_10
#check @Slow39.Local.w10_11
#print axioms Slow39.Local.w10_11
#check @Slow39.Local.w10_12
#print axioms Slow39.Local.w10_12
#check @Slow39.Local.w10_13
#print axioms Slow39.Local.w10_13
#check @Slow39.Local.w10_14
#print axioms Slow39.Local.w10_14
#check @Slow39.Local.w10_15
#print axioms Slow39.Local.w10_15
#check @Slow39.Local.w10_16
#print axioms Slow39.Local.w10_16
#check @Slow39.Local.w10_17
#print axioms Slow39.Local.w10_17
#check @Slow39.Local.w10_18
#print axioms Slow39.Local.w10_18
#check @Slow39.Local.w10_19
#print axioms Slow39.Local.w10_19
#check @Slow39.Local.w10_20
#print axioms Slow39.Local.w10_20
#check @Slow39.Local.w10_21
#print axioms Slow39.Local.w10_21
#check @Slow39.Local.w10_22
#print axioms Slow39.Local.w10_22
#check @Slow39.Local.w10_23
#print axioms Slow39.Local.w10_23
#check @Slow39.Local.w10_24
#print axioms Slow39.Local.w10_24
#check @Slow39.Local.w10_25
#print axioms Slow39.Local.w10_25
#check @Slow39.Local.w10_26
#print axioms Slow39.Local.w10_26
#check @Slow39.Local.w10_27
#print axioms Slow39.Local.w10_27
#check @Slow39.Local.w10_28
#print axioms Slow39.Local.w10_28
#check @Slow39.Local.w10_29
#print axioms Slow39.Local.w10_29
#check @Slow39.Local.w10_30
#print axioms Slow39.Local.w10_30
#check @Slow39.Local.w10_31
#print axioms Slow39.Local.w10_31
#check @Slow39.Local.w10_32
#print axioms Slow39.Local.w10_32
#check @Slow39.Local.w10_33
#print axioms Slow39.Local.w10_33
#check @Slow39.Local.w10_34
#print axioms Slow39.Local.w10_34
#check @Slow39.Local.w10_35
#print axioms Slow39.Local.w10_35
#check @Slow39.Local.w10_36
#print axioms Slow39.Local.w10_36
#check @Slow39.Local.w10_37
#print axioms Slow39.Local.w10_37
#check @Slow39.Local.w10_38
#print axioms Slow39.Local.w10_38
#check @Slow39.Local.w10_39
#print axioms Slow39.Local.w10_39
#check @Slow39.Local.w10_40
#print axioms Slow39.Local.w10_40
#check @Slow39.Local.w10_41
#print axioms Slow39.Local.w10_41
#check @Slow39.Local.w10_42
#print axioms Slow39.Local.w10_42
#check @Slow39.Local.w10_43
#print axioms Slow39.Local.w10_43
#check @Slow39.Local.w10_44
#print axioms Slow39.Local.w10_44
#check @Slow39.Local.w10_45
#print axioms Slow39.Local.w10_45
#check @Slow39.Local.w10_46
#print axioms Slow39.Local.w10_46
#check @Slow39.Local.w10_47
#print axioms Slow39.Local.w10_47
#check @Slow39.Local.w10_48
#print axioms Slow39.Local.w10_48
#check @Slow39.Local.w10_49
#print axioms Slow39.Local.w10_49
#check @Slow39.Local.w10_50
#print axioms Slow39.Local.w10_50
#check @Slow39.Local.w10_51
#print axioms Slow39.Local.w10_51
#check @Slow39.Local.w10_52
#print axioms Slow39.Local.w10_52
#check @Slow39.Local.w10_53
#print axioms Slow39.Local.w10_53
#check @Slow39.Local.w10_54
#print axioms Slow39.Local.w10_54
#check @Slow39.Local.w10_55
#print axioms Slow39.Local.w10_55
#check @Slow39.Local.w10_56
#print axioms Slow39.Local.w10_56
#check @Slow39.Local.w10_57
#print axioms Slow39.Local.w10_57
#check @Slow39.Local.w10_58
#print axioms Slow39.Local.w10_58
#check @Slow39.Local.w10_59
#print axioms Slow39.Local.w10_59
#check @Slow39.Local.w10_60
#print axioms Slow39.Local.w10_60
#check @Slow39.Local.w10_61
#print axioms Slow39.Local.w10_61
#check @Slow39.Local.w10_62
#print axioms Slow39.Local.w10_62
#check @Slow39.Local.w10_63
#print axioms Slow39.Local.w10_63
#check @Slow39.Local.w10_64
#print axioms Slow39.Local.w10_64
#check @Slow39.Local.w10_65
#print axioms Slow39.Local.w10_65
#check @Slow39.Local.w10_66
#print axioms Slow39.Local.w10_66
#check @Slow39.Local.w10_67
#print axioms Slow39.Local.w10_67
#check @Slow39.Local.w10_68
#print axioms Slow39.Local.w10_68
#check @Slow39.Local.w10_69
#print axioms Slow39.Local.w10_69
#check @Slow39.Local.w10_70
#print axioms Slow39.Local.w10_70
#check @Slow39.Local.w10_71
#print axioms Slow39.Local.w10_71
#check @Slow39.Local.w10_72
#print axioms Slow39.Local.w10_72
#check @Slow39.Local.w10_73
#print axioms Slow39.Local.w10_73
#check @Slow39.Local.w10_74
#print axioms Slow39.Local.w10_74
#check @Slow39.Local.w10_75
#print axioms Slow39.Local.w10_75
#check @Slow39.Local.w10_76
#print axioms Slow39.Local.w10_76
#check @Slow39.Local.w10_77
#print axioms Slow39.Local.w10_77
#check @Slow39.Local.w10_78
#print axioms Slow39.Local.w10_78
#check @Slow39.Local.w10_79
#print axioms Slow39.Local.w10_79
#check @Slow39.Local.w10_80
#print axioms Slow39.Local.w10_80
#check @Slow39.Local.w10_81
#print axioms Slow39.Local.w10_81
#check @Slow39.Local.w10_82
#print axioms Slow39.Local.w10_82
#check @Slow39.Local.w10_83
#print axioms Slow39.Local.w10_83
#check @Slow39.Local.w10_84
#print axioms Slow39.Local.w10_84
#check @Slow39.Local.w10_85
#print axioms Slow39.Local.w10_85
#check @Slow39.Local.w10_86
#print axioms Slow39.Local.w10_86
#check @Slow39.Local.w10_87
#print axioms Slow39.Local.w10_87
#check @Slow39.Local.w10_88
#print axioms Slow39.Local.w10_88
#check @Slow39.Local.w10_89
#print axioms Slow39.Local.w10_89
#check @Slow39.Local.w10_90
#print axioms Slow39.Local.w10_90
#check @Slow39.Local.w10_91
#print axioms Slow39.Local.w10_91
#check @Slow39.Local.w10_92
#print axioms Slow39.Local.w10_92
#check @Slow39.Local.w10_93
#print axioms Slow39.Local.w10_93
#check @Slow39.Local.w10_94
#print axioms Slow39.Local.w10_94
#check @Slow39.Local.w10_95
#print axioms Slow39.Local.w10_95
#check @Slow39.Local.w10_96
#print axioms Slow39.Local.w10_96
#check @Slow39.Local.w10_97
#print axioms Slow39.Local.w10_97
#check @Slow39.Local.w10_98
#print axioms Slow39.Local.w10_98
#check @Slow39.Local.w10_99
#print axioms Slow39.Local.w10_99
#check @Slow39.Local.w10_100
#print axioms Slow39.Local.w10_100
#check @Slow39.Local.w10_101
#print axioms Slow39.Local.w10_101
#check @Slow39.Local.w10_102
#print axioms Slow39.Local.w10_102
#check @Slow39.Local.w10_103
#print axioms Slow39.Local.w10_103
#check @Slow39.Local.w10_104
#print axioms Slow39.Local.w10_104
#check @Slow39.Local.w10_105
#print axioms Slow39.Local.w10_105
#check @Slow39.Local.w10_106
#print axioms Slow39.Local.w10_106
#check @Slow39.Local.w10_107
#print axioms Slow39.Local.w10_107
#check @Slow39.Local.w10_108
#print axioms Slow39.Local.w10_108
#check @Slow39.Local.w10_109
#print axioms Slow39.Local.w10_109
#check @Slow39.Local.w10_110
#print axioms Slow39.Local.w10_110
#check @Slow39.Local.w10_111
#print axioms Slow39.Local.w10_111
#check @Slow39.Local.w10_112
#print axioms Slow39.Local.w10_112
#check @Slow39.Local.w10_113
#print axioms Slow39.Local.w10_113
#check @Slow39.Local.w10_114
#print axioms Slow39.Local.w10_114
#check @Slow39.Local.w10_115
#print axioms Slow39.Local.w10_115
#check @Slow39.Local.w10_116
#print axioms Slow39.Local.w10_116
#check @Slow39.Local.w10_117
#print axioms Slow39.Local.w10_117
#check @Slow39.Local.w10_118
#print axioms Slow39.Local.w10_118
#check @Slow39.Local.w10_119
#print axioms Slow39.Local.w10_119
#check @Slow39.Local.w10_120
#print axioms Slow39.Local.w10_120
#check @Slow39.Local.w10_121
#print axioms Slow39.Local.w10_121
#check @Slow39.Local.w10_122
#print axioms Slow39.Local.w10_122
#check @Slow39.Local.w10_123
#print axioms Slow39.Local.w10_123
#check @Slow39.Local.w10_124
#print axioms Slow39.Local.w10_124
#check @Slow39.Local.w10_125
#print axioms Slow39.Local.w10_125
#check @Slow39.Local.w10_126
#print axioms Slow39.Local.w10_126
#check @Slow39.Local.w10_127
#print axioms Slow39.Local.w10_127
#check @Slow39.Local.w10_128
#print axioms Slow39.Local.w10_128
#check @Slow39.Local.w10_129
#print axioms Slow39.Local.w10_129
#check @Slow39.Local.w10_130
#print axioms Slow39.Local.w10_130
#check @Slow39.Local.w10_131
#print axioms Slow39.Local.w10_131
#check @Slow39.Local.w10_132
#print axioms Slow39.Local.w10_132
#check @Slow39.Local.w10_133
#print axioms Slow39.Local.w10_133
#check @Slow39.Local.w10_134
#print axioms Slow39.Local.w10_134
#check @Slow39.Local.w10_135
#print axioms Slow39.Local.w10_135
#check @Slow39.Local.w10_136
#print axioms Slow39.Local.w10_136
#check @Slow39.Local.w10_137
#print axioms Slow39.Local.w10_137
#check @Slow39.Local.w10_138
#print axioms Slow39.Local.w10_138
#check @Slow39.Local.w10_139
#print axioms Slow39.Local.w10_139
#check @Slow39.Local.w10_140
#print axioms Slow39.Local.w10_140
#check @Slow39.Local.w10_141
#print axioms Slow39.Local.w10_141
#check @Slow39.Local.w10_142
#print axioms Slow39.Local.w10_142
#check @Slow39.Local.w10_143
#print axioms Slow39.Local.w10_143
#check @Slow39.Local.w10_144
#print axioms Slow39.Local.w10_144
#check @Slow39.Local.w10_145
#print axioms Slow39.Local.w10_145
#check @Slow39.Local.w10_146
#print axioms Slow39.Local.w10_146
#check @Slow39.Local.w10_147
#print axioms Slow39.Local.w10_147
#check @Slow39.Local.w10_148
#print axioms Slow39.Local.w10_148
#check @Slow39.Local.w10_149
#print axioms Slow39.Local.w10_149
#check @Slow39.Local.w10_150
#print axioms Slow39.Local.w10_150
#check @Slow39.Local.w10_151
#print axioms Slow39.Local.w10_151
#check @Slow39.Local.w10_152
#print axioms Slow39.Local.w10_152
#check @Slow39.Local.w10_153
#print axioms Slow39.Local.w10_153
#check @Slow39.Local.w10_154
#print axioms Slow39.Local.w10_154
#check @Slow39.Local.w10_155
#print axioms Slow39.Local.w10_155
#check @Slow39.Local.w10_156
#print axioms Slow39.Local.w10_156
#check @Slow39.Local.w10_157
#print axioms Slow39.Local.w10_157
#check @Slow39.Local.w10_158
#print axioms Slow39.Local.w10_158
#check @Slow39.Local.w10_159
#print axioms Slow39.Local.w10_159
#check @Slow39.Local.w10_160
#print axioms Slow39.Local.w10_160
#check @Slow39.Local.w10_161
#print axioms Slow39.Local.w10_161
#check @Slow39.Local.w10_162
#print axioms Slow39.Local.w10_162
#check @Slow39.Local.w10_163
#print axioms Slow39.Local.w10_163
#check @Slow39.Local.w10_164
#print axioms Slow39.Local.w10_164
#check @Slow39.Local.w10_165
#print axioms Slow39.Local.w10_165
#check @Slow39.Local.w10_166
#print axioms Slow39.Local.w10_166
#check @Slow39.Local.w10_167
#print axioms Slow39.Local.w10_167
#check @Slow39.Local.w10_168
#print axioms Slow39.Local.w10_168
#check @Slow39.Local.w10_169
#print axioms Slow39.Local.w10_169
#check @Slow39.Local.w10_170
#print axioms Slow39.Local.w10_170
#check @Slow39.Local.w10_171
#print axioms Slow39.Local.w10_171
#check @Slow39.Local.w10_172
#print axioms Slow39.Local.w10_172
#check @Slow39.Local.w10_173
#print axioms Slow39.Local.w10_173
#check @Slow39.Local.w10_174
#print axioms Slow39.Local.w10_174
#check @Slow39.Local.w10_175
#print axioms Slow39.Local.w10_175
#check @Slow39.Local.w10_176
#print axioms Slow39.Local.w10_176
#check @Slow39.Local.w10_177
#print axioms Slow39.Local.w10_177
#check @Slow39.Local.w10_178
#print axioms Slow39.Local.w10_178
#check @Slow39.Local.w10_179
#print axioms Slow39.Local.w10_179
#check @Slow39.Local.w10_180
#print axioms Slow39.Local.w10_180
#check @Slow39.Local.w10_181
#print axioms Slow39.Local.w10_181
#check @Slow39.Local.w10_182
#print axioms Slow39.Local.w10_182
#check @Slow39.Local.w10_183
#print axioms Slow39.Local.w10_183
#check @Slow39.Local.w10_184
#print axioms Slow39.Local.w10_184
#check @Slow39.Local.w10_185
#print axioms Slow39.Local.w10_185
#check @Slow39.Local.w10_186
#print axioms Slow39.Local.w10_186
#check @Slow39.Local.w10_187
#print axioms Slow39.Local.w10_187
#check @Slow39.Local.w10_188
#print axioms Slow39.Local.w10_188
#check @Slow39.Local.w10_189
#print axioms Slow39.Local.w10_189
#check @Slow39.Local.w10_190
#print axioms Slow39.Local.w10_190
#check @Slow39.Local.w10_191
#print axioms Slow39.Local.w10_191
#check @Slow39.Local.w10_192
#print axioms Slow39.Local.w10_192
#check @Slow39.Local.w10_193
#print axioms Slow39.Local.w10_193
#check @Slow39.Local.w10_194
#print axioms Slow39.Local.w10_194
#check @Slow39.Local.w10_195
#print axioms Slow39.Local.w10_195
#check @Slow39.Local.w10_196
#print axioms Slow39.Local.w10_196
#check @Slow39.Local.w10_197
#print axioms Slow39.Local.w10_197
#check @Slow39.Local.w10_198
#print axioms Slow39.Local.w10_198
#check @Slow39.Local.w10_199
#print axioms Slow39.Local.w10_199
#check @Slow39.Local.w10_200
#print axioms Slow39.Local.w10_200
#check @Slow39.Local.w10_201
#print axioms Slow39.Local.w10_201
#check @Slow39.Local.w10_202
#print axioms Slow39.Local.w10_202
#check @Slow39.Local.w10_203
#print axioms Slow39.Local.w10_203
#check @Slow39.Local.w10_204
#print axioms Slow39.Local.w10_204
#check @Slow39.Local.w10_205
#print axioms Slow39.Local.w10_205
#check @Slow39.Local.w10_206
#print axioms Slow39.Local.w10_206
#check @Slow39.Local.w10_207
#print axioms Slow39.Local.w10_207
#check @Slow39.Local.w10_208
#print axioms Slow39.Local.w10_208
#check @Slow39.Local.w10_209
#print axioms Slow39.Local.w10_209
#check @Slow39.Local.w10_210
#print axioms Slow39.Local.w10_210
#check @Slow39.Local.w10_211
#print axioms Slow39.Local.w10_211
#check @Slow39.Local.w10_212
#print axioms Slow39.Local.w10_212
#check @Slow39.Local.w10_213
#print axioms Slow39.Local.w10_213
#check @Slow39.Local.w10_214
#print axioms Slow39.Local.w10_214
#check @Slow39.Local.w10_215
#print axioms Slow39.Local.w10_215
#check @Slow39.Local.w10_216
#print axioms Slow39.Local.w10_216
#check @Slow39.Local.w10_217
#print axioms Slow39.Local.w10_217
#check @Slow39.Local.w10_218
#print axioms Slow39.Local.w10_218
#check @Slow39.Local.w10_219
#print axioms Slow39.Local.w10_219
#check @Slow39.Local.w10_220
#print axioms Slow39.Local.w10_220
#check @Slow39.Local.w10_221
#print axioms Slow39.Local.w10_221
#check @Slow39.Local.w10_222
#print axioms Slow39.Local.w10_222
#check @Slow39.Local.w10_223
#print axioms Slow39.Local.w10_223
#check @Slow39.Local.w10_224
#print axioms Slow39.Local.w10_224
#check @Slow39.Local.w10_225
#print axioms Slow39.Local.w10_225
#check @Slow39.Local.w10_226
#print axioms Slow39.Local.w10_226
#check @Slow39.Local.w10_227
#print axioms Slow39.Local.w10_227
#check @Slow39.Local.w10_228
#print axioms Slow39.Local.w10_228
#check @Slow39.Local.w10_229
#print axioms Slow39.Local.w10_229
#check @Slow39.Local.w10_230
#print axioms Slow39.Local.w10_230
#check @Slow39.Local.w10_231
#print axioms Slow39.Local.w10_231
#check @Slow39.Local.w10_232
#print axioms Slow39.Local.w10_232
#check @Slow39.Local.w10_233
#print axioms Slow39.Local.w10_233
#check @Slow39.Local.w10_234
#print axioms Slow39.Local.w10_234
#check @Slow39.Local.w10_235
#print axioms Slow39.Local.w10_235
#check @Slow39.Local.w10_236
#print axioms Slow39.Local.w10_236
#check @Slow39.Local.w10_237
#print axioms Slow39.Local.w10_237
#check @Slow39.Local.w10_238
#print axioms Slow39.Local.w10_238
#check @Slow39.Local.w10_239
#print axioms Slow39.Local.w10_239
#check @Slow39.Local.w10_240
#print axioms Slow39.Local.w10_240
#check @Slow39.Local.w10_241
#print axioms Slow39.Local.w10_241
#check @Slow39.Local.w10_242
#print axioms Slow39.Local.w10_242
#check @Slow39.Local.w10_243
#print axioms Slow39.Local.w10_243
#check @Slow39.Local.w10_244
#print axioms Slow39.Local.w10_244
#check @Slow39.Local.w10_245
#print axioms Slow39.Local.w10_245
#check @Slow39.Local.w10_246
#print axioms Slow39.Local.w10_246
#check @Slow39.Local.w10_247
#print axioms Slow39.Local.w10_247
#check @Slow39.Local.w10_248
#print axioms Slow39.Local.w10_248
#check @Slow39.Local.w10_249
#print axioms Slow39.Local.w10_249
#check @Slow39.Local.w10_250
#print axioms Slow39.Local.w10_250
#check @Slow39.Local.w10_251
#print axioms Slow39.Local.w10_251
#check @Slow39.Local.w10_252
#print axioms Slow39.Local.w10_252
#check @Slow39.Local.w10_253
#print axioms Slow39.Local.w10_253
#check @Slow39.Local.w10_254
#print axioms Slow39.Local.w10_254
#check @Slow39.Local.w10_255
#print axioms Slow39.Local.w10_255
#check @Slow39.Local.w10_256
#print axioms Slow39.Local.w10_256
#check @Slow39.Local.w10_257
#print axioms Slow39.Local.w10_257
#check @Slow39.Local.w10_258
#print axioms Slow39.Local.w10_258
#check @Slow39.Local.w10_259
#print axioms Slow39.Local.w10_259
#check @Slow39.Local.w10_260
#print axioms Slow39.Local.w10_260
#check @Slow39.Local.w10_261
#print axioms Slow39.Local.w10_261
#check @Slow39.Local.w10_262
#print axioms Slow39.Local.w10_262
#check @Slow39.Local.w10_263
#print axioms Slow39.Local.w10_263
#check @Slow39.Local.w10_264
#print axioms Slow39.Local.w10_264
#check @Slow39.Local.w10_265
#print axioms Slow39.Local.w10_265
#check @Slow39.Local.w10_266
#print axioms Slow39.Local.w10_266
#check @Slow39.Local.w10_267
#print axioms Slow39.Local.w10_267
#check @Slow39.Local.w10_268
#print axioms Slow39.Local.w10_268
#check @Slow39.Local.w10_269
#print axioms Slow39.Local.w10_269
#check @Slow39.Local.w10_270
#print axioms Slow39.Local.w10_270
#check @Slow39.Local.w10_271
#print axioms Slow39.Local.w10_271
#check @Slow39.Local.w10_272
#print axioms Slow39.Local.w10_272
#check @Slow39.Local.w10_273
#print axioms Slow39.Local.w10_273
#check @Slow39.Local.w10_274
#print axioms Slow39.Local.w10_274
#check @Slow39.Local.w10_275
#print axioms Slow39.Local.w10_275
#check @Slow39.Local.w10_276
#print axioms Slow39.Local.w10_276
#check @Slow39.Local.w10_277
#print axioms Slow39.Local.w10_277
#check @Slow39.Local.w10_278
#print axioms Slow39.Local.w10_278
#check @Slow39.Local.w10_279
#print axioms Slow39.Local.w10_279
#check @Slow39.Local.w10_280
#print axioms Slow39.Local.w10_280
#check @Slow39.Local.w10_281
#print axioms Slow39.Local.w10_281
#check @Slow39.Local.w10_282
#print axioms Slow39.Local.w10_282
#check @Slow39.Local.w10_283
#print axioms Slow39.Local.w10_283
#check @Slow39.Local.w10_284
#print axioms Slow39.Local.w10_284
#check @Slow39.Local.w10_285
#print axioms Slow39.Local.w10_285
#check @Slow39.Local.w10_286
#print axioms Slow39.Local.w10_286
#check @Slow39.Local.w10_287
#print axioms Slow39.Local.w10_287
#check @Slow39.Local.w10_288
#print axioms Slow39.Local.w10_288
#check @Slow39.Local.w10_289
#print axioms Slow39.Local.w10_289
#check @Slow39.Local.w10_290
#print axioms Slow39.Local.w10_290
#check @Slow39.Local.w10_291
#print axioms Slow39.Local.w10_291
#check @Slow39.Local.w10_292
#print axioms Slow39.Local.w10_292
#check @Slow39.Local.w10_293
#print axioms Slow39.Local.w10_293
#check @Slow39.Local.w10_294
#print axioms Slow39.Local.w10_294
#check @Slow39.Local.w10_295
#print axioms Slow39.Local.w10_295
#check @Slow39.Local.w10_296
#print axioms Slow39.Local.w10_296
#check @Slow39.Local.w10_297
#print axioms Slow39.Local.w10_297
#check @Slow39.Local.w10_298
#print axioms Slow39.Local.w10_298
#check @Slow39.Local.w10_299
#print axioms Slow39.Local.w10_299
#check @Slow39.Local.w10_300
#print axioms Slow39.Local.w10_300
#check @Slow39.Local.w10_301
#print axioms Slow39.Local.w10_301
#check @Slow39.Local.w10_302
#print axioms Slow39.Local.w10_302
#check @Slow39.Local.w10_303
#print axioms Slow39.Local.w10_303
#check @Slow39.Local.w10_304
#print axioms Slow39.Local.w10_304
#check @Slow39.Local.w10_305
#print axioms Slow39.Local.w10_305
#check @Slow39.Local.w10_306
#print axioms Slow39.Local.w10_306
#check @Slow39.Local.w10_307
#print axioms Slow39.Local.w10_307
#check @Slow39.Local.w10_308
#print axioms Slow39.Local.w10_308
#check @Slow39.Local.w10_309
#print axioms Slow39.Local.w10_309
#check @Slow39.Local.w10_310
#print axioms Slow39.Local.w10_310
#check @Slow39.Local.w10_311
#print axioms Slow39.Local.w10_311
#check @Slow39.Local.w10_312
#print axioms Slow39.Local.w10_312
#check @Slow39.Local.w10_313
#print axioms Slow39.Local.w10_313
#check @Slow39.Local.w10_314
#print axioms Slow39.Local.w10_314
#check @Slow39.Local.w10_315
#print axioms Slow39.Local.w10_315
#check @Slow39.Local.w10_316
#print axioms Slow39.Local.w10_316
#check @Slow39.Local.w10_317
#print axioms Slow39.Local.w10_317
#check @Slow39.Local.w10_318
#print axioms Slow39.Local.w10_318
#check @Slow39.Local.w10_319
#print axioms Slow39.Local.w10_319
#check @Slow39.Local.w10_320
#print axioms Slow39.Local.w10_320
#check @Slow39.Local.w10_321
#print axioms Slow39.Local.w10_321
#check @Slow39.Local.w10_322
#print axioms Slow39.Local.w10_322
#check @Slow39.Local.w10_323
#print axioms Slow39.Local.w10_323
#check @Slow39.Local.w10_324
#print axioms Slow39.Local.w10_324
#check @Slow39.Local.w10_325
#print axioms Slow39.Local.w10_325
#check @Slow39.Local.w10_326
#print axioms Slow39.Local.w10_326
#check @Slow39.Local.w10_327
#print axioms Slow39.Local.w10_327
#check @Slow39.Local.w10_328
#print axioms Slow39.Local.w10_328
#check @Slow39.Local.w10_329
#print axioms Slow39.Local.w10_329
#check @Slow39.Local.w10_330
#print axioms Slow39.Local.w10_330
#check @Slow39.Local.w10_331
#print axioms Slow39.Local.w10_331
#check @Slow39.Local.w10_332
#print axioms Slow39.Local.w10_332
#check @Slow39.Local.w10_333
#print axioms Slow39.Local.w10_333
#check @Slow39.Local.w10_334
#print axioms Slow39.Local.w10_334
#check @Slow39.Local.w10_335
#print axioms Slow39.Local.w10_335
#check @Slow39.Local.w10_336
#print axioms Slow39.Local.w10_336
#check @Slow39.Local.w10_337
#print axioms Slow39.Local.w10_337
#check @Slow39.Local.w10_338
#print axioms Slow39.Local.w10_338
#check @Slow39.Local.w10_339
#print axioms Slow39.Local.w10_339
#check @Slow39.Local.w10_340
#print axioms Slow39.Local.w10_340
#check @Slow39.Local.w10_341
#print axioms Slow39.Local.w10_341
#check @Slow39.Local.w10_342
#print axioms Slow39.Local.w10_342
#check @Slow39.Local.w10_343
#print axioms Slow39.Local.w10_343
#check @Slow39.Local.w10_344
#print axioms Slow39.Local.w10_344
#check @Slow39.Local.w10_345
#print axioms Slow39.Local.w10_345
#check @Slow39.Local.w10_346
#print axioms Slow39.Local.w10_346
#check @Slow39.Local.w10_347
#print axioms Slow39.Local.w10_347
#check @Slow39.Local.w10_348
#print axioms Slow39.Local.w10_348
#check @Slow39.Local.w10_349
#print axioms Slow39.Local.w10_349
#check @Slow39.Local.w10_350
#print axioms Slow39.Local.w10_350
#check @Slow39.Local.w10_351
#print axioms Slow39.Local.w10_351
#check @Slow39.Local.w10_352
#print axioms Slow39.Local.w10_352
#check @Slow39.Local.w10_353
#print axioms Slow39.Local.w10_353
#check @Slow39.Local.w10_354
#print axioms Slow39.Local.w10_354
#check @Slow39.Local.w10_355
#print axioms Slow39.Local.w10_355
#check @Slow39.Local.w10_356
#print axioms Slow39.Local.w10_356
#check @Slow39.Local.w10_357
#print axioms Slow39.Local.w10_357
#check @Slow39.Local.w10_358
#print axioms Slow39.Local.w10_358
#check @Slow39.Local.w10_359
#print axioms Slow39.Local.w10_359
#check @Slow39.Local.w10_360
#print axioms Slow39.Local.w10_360
#check @Slow39.Local.w10_361
#print axioms Slow39.Local.w10_361
#check @Slow39.Local.w10_362
#print axioms Slow39.Local.w10_362
#check @Slow39.Local.w10_363
#print axioms Slow39.Local.w10_363
#check @Slow39.Local.w10_364
#print axioms Slow39.Local.w10_364
#check @Slow39.Local.w10_365
#print axioms Slow39.Local.w10_365
#check @Slow39.Local.w10_366
#print axioms Slow39.Local.w10_366
#check @Slow39.Local.w10_367
#print axioms Slow39.Local.w10_367
#check @Slow39.Local.w10_368
#print axioms Slow39.Local.w10_368
#check @Slow39.Local.w10_369
#print axioms Slow39.Local.w10_369
#check @Slow39.Local.w10_370
#print axioms Slow39.Local.w10_370
#check @Slow39.Local.w10_371
#print axioms Slow39.Local.w10_371
#check @Slow39.Local.w10_372
#print axioms Slow39.Local.w10_372
#check @Slow39.Local.w10_373
#print axioms Slow39.Local.w10_373
#check @Slow39.Local.w10_374
#print axioms Slow39.Local.w10_374
#check @Slow39.Local.w10_375
#print axioms Slow39.Local.w10_375
#check @Slow39.Local.w10_376
#print axioms Slow39.Local.w10_376
#check @Slow39.Local.w10_377
#print axioms Slow39.Local.w10_377
#check @Slow39.Local.w10_378
#print axioms Slow39.Local.w10_378
#check @Slow39.Local.w10_379
#print axioms Slow39.Local.w10_379
#check @Slow39.Local.w10_380
#print axioms Slow39.Local.w10_380
#check @Slow39.Local.w10_381
#print axioms Slow39.Local.w10_381
#check @Slow39.Local.w10_382
#print axioms Slow39.Local.w10_382
#check @Slow39.Local.w10_383
#print axioms Slow39.Local.w10_383
#check @Slow39.Local.w10_384
#print axioms Slow39.Local.w10_384
#check @Slow39.Local.w10_385
#print axioms Slow39.Local.w10_385
#check @Slow39.Local.w10_386
#print axioms Slow39.Local.w10_386
#check @Slow39.Local.w10_387
#print axioms Slow39.Local.w10_387
#check @Slow39.Local.w10_388
#print axioms Slow39.Local.w10_388
#check @Slow39.Local.w10_389
#print axioms Slow39.Local.w10_389
#check @Slow39.Local.w10_390
#print axioms Slow39.Local.w10_390
#check @Slow39.Local.w10_391
#print axioms Slow39.Local.w10_391
#check @Slow39.Local.w10_392
#print axioms Slow39.Local.w10_392
#check @Slow39.Local.w10_393
#print axioms Slow39.Local.w10_393
#check @Slow39.Local.w10_394
#print axioms Slow39.Local.w10_394
#check @Slow39.Local.w10_395
#print axioms Slow39.Local.w10_395
#check @Slow39.Local.w10_396
#print axioms Slow39.Local.w10_396
#check @Slow39.Local.w10_397
#print axioms Slow39.Local.w10_397
#check @Slow39.Local.w10_398
#print axioms Slow39.Local.w10_398
#check @Slow39.Local.w10_399
#print axioms Slow39.Local.w10_399
#check @Slow39.Local.w10_400
#print axioms Slow39.Local.w10_400
#check @Slow39.Local.w10_401
#print axioms Slow39.Local.w10_401
#check @Slow39.Local.w10_402
#print axioms Slow39.Local.w10_402
#check @Slow39.Local.w10_403
#print axioms Slow39.Local.w10_403
#check @Slow39.Local.w10_404
#print axioms Slow39.Local.w10_404
#check @Slow39.Local.w10_405
#print axioms Slow39.Local.w10_405
#check @Slow39.Local.w10_406
#print axioms Slow39.Local.w10_406
#check @Slow39.Local.w10_407
#print axioms Slow39.Local.w10_407
#check @Slow39.Local.w10_408
#print axioms Slow39.Local.w10_408
#check @Slow39.Local.w10_409
#print axioms Slow39.Local.w10_409
#check @Slow39.Local.w10_410
#print axioms Slow39.Local.w10_410
#check @Slow39.Local.w10_411
#print axioms Slow39.Local.w10_411
#check @Slow39.Local.w10_412
#print axioms Slow39.Local.w10_412
#check @Slow39.Local.w10_413
#print axioms Slow39.Local.w10_413
#check @Slow39.Local.w10_414
#print axioms Slow39.Local.w10_414
#check @Slow39.Local.w10_415
#print axioms Slow39.Local.w10_415
#check @Slow39.Local.w10_416
#print axioms Slow39.Local.w10_416
#check @Slow39.Local.w10_417
#print axioms Slow39.Local.w10_417
#check @Slow39.Local.w10_418
#print axioms Slow39.Local.w10_418
#check @Slow39.Local.w10_419
#print axioms Slow39.Local.w10_419
#check @Slow39.Local.w10_420
#print axioms Slow39.Local.w10_420
#check @Slow39.Local.w10_421
#print axioms Slow39.Local.w10_421
#check @Slow39.Local.w10_422
#print axioms Slow39.Local.w10_422
#check @Slow39.Local.w10_423
#print axioms Slow39.Local.w10_423
#check @Slow39.Local.w10_424
#print axioms Slow39.Local.w10_424
#check @Slow39.Local.w10_425
#print axioms Slow39.Local.w10_425
#check @Slow39.Local.w10_426
#print axioms Slow39.Local.w10_426
#check @Slow39.Local.w10_427
#print axioms Slow39.Local.w10_427
#check @Slow39.Local.w10_428
#print axioms Slow39.Local.w10_428
#check @Slow39.Local.w10_429
#print axioms Slow39.Local.w10_429
#check @Slow39.Local.w10_430
#print axioms Slow39.Local.w10_430
#check @Slow39.Local.w10_431
#print axioms Slow39.Local.w10_431
#check @Slow39.Local.w10_432
#print axioms Slow39.Local.w10_432
#check @Slow39.Local.w10_433
#print axioms Slow39.Local.w10_433
#check @Slow39.Local.w10_434
#print axioms Slow39.Local.w10_434
#check @Slow39.Local.w10_435
#print axioms Slow39.Local.w10_435
#check @Slow39.Local.w10_436
#print axioms Slow39.Local.w10_436
#check @Slow39.Local.w10_437
#print axioms Slow39.Local.w10_437
#check @Slow39.Local.w10_438
#print axioms Slow39.Local.w10_438
#check @Slow39.Local.w10_439
#print axioms Slow39.Local.w10_439
#check @Slow39.Local.w10_440
#print axioms Slow39.Local.w10_440
#check @Slow39.Local.w10_441
#print axioms Slow39.Local.w10_441
#check @Slow39.Local.w10_442
#print axioms Slow39.Local.w10_442
#check @Slow39.Local.w10_443
#print axioms Slow39.Local.w10_443
#check @Slow39.Local.w10_444
#print axioms Slow39.Local.w10_444
#check @Slow39.Local.w10_445
#print axioms Slow39.Local.w10_445
#check @Slow39.Local.w10_446
#print axioms Slow39.Local.w10_446
#check @Slow39.Local.w10_447
#print axioms Slow39.Local.w10_447
#check @Slow39.Local.w10_448
#print axioms Slow39.Local.w10_448
#check @Slow39.Local.w10_449
#print axioms Slow39.Local.w10_449
#check @Slow39.Local.w10_450
#print axioms Slow39.Local.w10_450
#check @Slow39.Local.w10_451
#print axioms Slow39.Local.w10_451
#check @Slow39.Local.w10_452
#print axioms Slow39.Local.w10_452
#check @Slow39.Local.w10_453
#print axioms Slow39.Local.w10_453
#check @Slow39.Local.w10_454
#print axioms Slow39.Local.w10_454
#check @Slow39.Local.w10_455
#print axioms Slow39.Local.w10_455
#check @Slow39.Local.w10_456
#print axioms Slow39.Local.w10_456
#check @Slow39.Local.w10_457
#print axioms Slow39.Local.w10_457
#check @Slow39.Local.w10_458
#print axioms Slow39.Local.w10_458
#check @Slow39.Local.w10_459
#print axioms Slow39.Local.w10_459
#check @Slow39.Local.w10_460
#print axioms Slow39.Local.w10_460
#check @Slow39.Local.w10_461
#print axioms Slow39.Local.w10_461
#check @Slow39.Local.w10_462
#print axioms Slow39.Local.w10_462
#check @Slow39.Local.w10_463
#print axioms Slow39.Local.w10_463
#check @Slow39.Local.w10_464
#print axioms Slow39.Local.w10_464
#check @Slow39.Local.w10_465
#print axioms Slow39.Local.w10_465
#check @Slow39.Local.w10_466
#print axioms Slow39.Local.w10_466
#check @Slow39.Local.w10_467
#print axioms Slow39.Local.w10_467
#check @Slow39.Local.w10_468
#print axioms Slow39.Local.w10_468
#check @Slow39.Local.w10_469
#print axioms Slow39.Local.w10_469
#check @Slow39.Local.w10_470
#print axioms Slow39.Local.w10_470
#check @Slow39.Local.w10_471
#print axioms Slow39.Local.w10_471
#check @Slow39.Local.w10_472
#print axioms Slow39.Local.w10_472
#check @Slow39.Local.w10_473
#print axioms Slow39.Local.w10_473
#check @Slow39.Local.w10_474
#print axioms Slow39.Local.w10_474
#check @Slow39.Local.w10_475
#print axioms Slow39.Local.w10_475
#check @Slow39.Local.w10_476
#print axioms Slow39.Local.w10_476
#check @Slow39.Local.w10_477
#print axioms Slow39.Local.w10_477
#check @Slow39.Local.w10_478
#print axioms Slow39.Local.w10_478
#check @Slow39.Local.w10_479
#print axioms Slow39.Local.w10_479
#check @Slow39.Local.w10_480
#print axioms Slow39.Local.w10_480
#check @Slow39.Local.w10_481
#print axioms Slow39.Local.w10_481
#check @Slow39.Local.w10_482
#print axioms Slow39.Local.w10_482
#check @Slow39.Local.w10_483
#print axioms Slow39.Local.w10_483
#check @Slow39.Local.w10_484
#print axioms Slow39.Local.w10_484
#check @Slow39.Local.w10_485
#print axioms Slow39.Local.w10_485
#check @Slow39.Local.w10_486
#print axioms Slow39.Local.w10_486
#check @Slow39.Local.w10_487
#print axioms Slow39.Local.w10_487
#check @Slow39.Local.w10_488
#print axioms Slow39.Local.w10_488
#check @Slow39.Local.w10_489
#print axioms Slow39.Local.w10_489
#check @Slow39.Local.w10_490
#print axioms Slow39.Local.w10_490
#check @Slow39.Local.w10_491
#print axioms Slow39.Local.w10_491
#check @Slow39.Local.w10_492
#print axioms Slow39.Local.w10_492
#check @Slow39.Local.w10_493
#print axioms Slow39.Local.w10_493
#check @Slow39.Local.w10_494
#print axioms Slow39.Local.w10_494
#check @Slow39.Local.w10_495
#print axioms Slow39.Local.w10_495
#check @Slow39.Local.w10_496
#print axioms Slow39.Local.w10_496
#check @Slow39.Local.w10_497
#print axioms Slow39.Local.w10_497
#check @Slow39.Local.w10_498
#print axioms Slow39.Local.w10_498
#check @Slow39.Local.w10_499
#print axioms Slow39.Local.w10_499
#check @Slow39.Local.w10_500
#print axioms Slow39.Local.w10_500
#check @Slow39.Local.w10_501
#print axioms Slow39.Local.w10_501
#check @Slow39.Local.w10_502
#print axioms Slow39.Local.w10_502
#check @Slow39.Local.w10_503
#print axioms Slow39.Local.w10_503
#check @Slow39.Local.w10_504
#print axioms Slow39.Local.w10_504
#check @Slow39.Local.w10_505
#print axioms Slow39.Local.w10_505
#check @Slow39.Local.w10_506
#print axioms Slow39.Local.w10_506
#check @Slow39.Local.w10_507
#print axioms Slow39.Local.w10_507
#check @Slow39.Local.w10_508
#print axioms Slow39.Local.w10_508
#check @Slow39.Local.w10_509
#print axioms Slow39.Local.w10_509
#check @Slow39.Local.w10_510
#print axioms Slow39.Local.w10_510
#check @Slow39.Local.w10_511
#print axioms Slow39.Local.w10_511
#check @Slow39.Local.w10_512
#print axioms Slow39.Local.w10_512
#check @Slow39.Local.w10_513
#print axioms Slow39.Local.w10_513
#check @Slow39.Local.w10_514
#print axioms Slow39.Local.w10_514
#check @Slow39.Local.w10_515
#print axioms Slow39.Local.w10_515
#check @Slow39.Local.w10_516
#print axioms Slow39.Local.w10_516
#check @Slow39.Local.w10_517
#print axioms Slow39.Local.w10_517
#check @Slow39.Local.w10_518
#print axioms Slow39.Local.w10_518
#check @Slow39.Local.w10_519
#print axioms Slow39.Local.w10_519
#check @Slow39.Local.w10_520
#print axioms Slow39.Local.w10_520
#check @Slow39.Local.w10_521
#print axioms Slow39.Local.w10_521
#check @Slow39.Local.w10_522
#print axioms Slow39.Local.w10_522
#check @Slow39.Local.w10_523
#print axioms Slow39.Local.w10_523
#check @Slow39.Local.w10_524
#print axioms Slow39.Local.w10_524
#check @Slow39.Local.w11_0
#print axioms Slow39.Local.w11_0
#check @Slow39.Local.w11_1
#print axioms Slow39.Local.w11_1
#check @Slow39.Local.w11_2
#print axioms Slow39.Local.w11_2
#check @Slow39.Local.w11_3
#print axioms Slow39.Local.w11_3
#check @Slow39.Local.w11_4
#print axioms Slow39.Local.w11_4
#check @Slow39.Local.w11_5
#print axioms Slow39.Local.w11_5
#check @Slow39.Local.w11_6
#print axioms Slow39.Local.w11_6
#check @Slow39.Local.w11_7
#print axioms Slow39.Local.w11_7
#check @Slow39.Local.w11_8
#print axioms Slow39.Local.w11_8
#check @Slow39.Local.w11_9
#print axioms Slow39.Local.w11_9
#check @Slow39.Local.w11_10
#print axioms Slow39.Local.w11_10
#check @Slow39.Local.w11_11
#print axioms Slow39.Local.w11_11
#check @Slow39.Local.w11_12
#print axioms Slow39.Local.w11_12
#check @Slow39.Local.w11_13
#print axioms Slow39.Local.w11_13
#check @Slow39.Local.w11_14
#print axioms Slow39.Local.w11_14
#check @Slow39.Local.w11_15
#print axioms Slow39.Local.w11_15
#check @Slow39.Local.w11_16
#print axioms Slow39.Local.w11_16
#check @Slow39.Local.w11_17
#print axioms Slow39.Local.w11_17
#check @Slow39.Local.w11_18
#print axioms Slow39.Local.w11_18
#check @Slow39.Local.w11_19
#print axioms Slow39.Local.w11_19
#check @Slow39.Local.w11_20
#print axioms Slow39.Local.w11_20
#check @Slow39.Local.w11_21
#print axioms Slow39.Local.w11_21
#check @Slow39.Local.w11_22
#print axioms Slow39.Local.w11_22
#check @Slow39.Local.w11_23
#print axioms Slow39.Local.w11_23
#check @Slow39.Local.w11_24
#print axioms Slow39.Local.w11_24
#check @Slow39.Local.w11_25
#print axioms Slow39.Local.w11_25
#check @Slow39.Local.w11_26
#print axioms Slow39.Local.w11_26
#check @Slow39.Local.w11_27
#print axioms Slow39.Local.w11_27
#check @Slow39.Local.w11_28
#print axioms Slow39.Local.w11_28
#check @Slow39.Local.w11_29
#print axioms Slow39.Local.w11_29
#check @Slow39.Local.w11_30
#print axioms Slow39.Local.w11_30
#check @Slow39.Local.w11_31
#print axioms Slow39.Local.w11_31
#check @Slow39.Local.w11_32
#print axioms Slow39.Local.w11_32
#check @Slow39.Local.w11_33
#print axioms Slow39.Local.w11_33
#check @Slow39.Local.w11_34
#print axioms Slow39.Local.w11_34
#check @Slow39.Local.w11_35
#print axioms Slow39.Local.w11_35
#check @Slow39.Local.w11_36
#print axioms Slow39.Local.w11_36
#check @Slow39.Local.w11_37
#print axioms Slow39.Local.w11_37
#check @Slow39.Local.w11_38
#print axioms Slow39.Local.w11_38
#check @Slow39.Local.w11_39
#print axioms Slow39.Local.w11_39
#check @Slow39.Local.w11_40
#print axioms Slow39.Local.w11_40
#check @Slow39.Local.w11_41
#print axioms Slow39.Local.w11_41
#check @Slow39.Local.w11_42
#print axioms Slow39.Local.w11_42
#check @Slow39.Local.w11_43
#print axioms Slow39.Local.w11_43
#check @Slow39.Local.w11_44
#print axioms Slow39.Local.w11_44
#check @Slow39.Local.w11_45
#print axioms Slow39.Local.w11_45
#check @Slow39.Local.w11_46
#print axioms Slow39.Local.w11_46
#check @Slow39.Local.w11_47
#print axioms Slow39.Local.w11_47
#check @Slow39.Local.w11_48
#print axioms Slow39.Local.w11_48
#check @Slow39.Local.w11_49
#print axioms Slow39.Local.w11_49
#check @Slow39.Local.w11_50
#print axioms Slow39.Local.w11_50
#check @Slow39.Local.w11_51
#print axioms Slow39.Local.w11_51
#check @Slow39.Local.w11_52
#print axioms Slow39.Local.w11_52
#check @Slow39.Local.w11_53
#print axioms Slow39.Local.w11_53
#check @Slow39.Local.w11_54
#print axioms Slow39.Local.w11_54
#check @Slow39.Local.w11_55
#print axioms Slow39.Local.w11_55
#check @Slow39.Local.w11_56
#print axioms Slow39.Local.w11_56
#check @Slow39.Local.w11_57
#print axioms Slow39.Local.w11_57
#check @Slow39.Local.w11_58
#print axioms Slow39.Local.w11_58
#check @Slow39.Local.w11_59
#print axioms Slow39.Local.w11_59
#check @Slow39.Local.w11_60
#print axioms Slow39.Local.w11_60
#check @Slow39.Local.w11_61
#print axioms Slow39.Local.w11_61
#check @Slow39.Local.w11_62
#print axioms Slow39.Local.w11_62
#check @Slow39.Local.w11_63
#print axioms Slow39.Local.w11_63
#check @Slow39.Local.w11_64
#print axioms Slow39.Local.w11_64
#check @Slow39.Local.w11_65
#print axioms Slow39.Local.w11_65
#check @Slow39.Local.w11_66
#print axioms Slow39.Local.w11_66
#check @Slow39.Local.w11_67
#print axioms Slow39.Local.w11_67
#check @Slow39.Local.w11_68
#print axioms Slow39.Local.w11_68
#check @Slow39.Local.w11_69
#print axioms Slow39.Local.w11_69
#check @Slow39.Local.w11_70
#print axioms Slow39.Local.w11_70
#check @Slow39.Local.w11_71
#print axioms Slow39.Local.w11_71
#check @Slow39.Local.w11_72
#print axioms Slow39.Local.w11_72
#check @Slow39.Local.w11_73
#print axioms Slow39.Local.w11_73
#check @Slow39.Local.w11_74
#print axioms Slow39.Local.w11_74
#check @Slow39.Local.w11_75
#print axioms Slow39.Local.w11_75
#check @Slow39.Local.w11_76
#print axioms Slow39.Local.w11_76
#check @Slow39.Local.w11_77
#print axioms Slow39.Local.w11_77
#check @Slow39.Local.w11_78
#print axioms Slow39.Local.w11_78
#check @Slow39.Local.w11_79
#print axioms Slow39.Local.w11_79
#check @Slow39.Local.w11_80
#print axioms Slow39.Local.w11_80
#check @Slow39.Local.w11_81
#print axioms Slow39.Local.w11_81
#check @Slow39.Local.w11_82
#print axioms Slow39.Local.w11_82
#check @Slow39.Local.w11_83
#print axioms Slow39.Local.w11_83
#check @Slow39.Local.w11_84
#print axioms Slow39.Local.w11_84
#check @Slow39.Local.w11_85
#print axioms Slow39.Local.w11_85
#check @Slow39.Local.w11_86
#print axioms Slow39.Local.w11_86
#check @Slow39.Local.w11_87
#print axioms Slow39.Local.w11_87
#check @Slow39.Local.w11_88
#print axioms Slow39.Local.w11_88
#check @Slow39.Local.w11_89
#print axioms Slow39.Local.w11_89
#check @Slow39.Local.w11_90
#print axioms Slow39.Local.w11_90
#check @Slow39.Local.w11_91
#print axioms Slow39.Local.w11_91
#check @Slow39.Local.w11_92
#print axioms Slow39.Local.w11_92
#check @Slow39.Local.w11_93
#print axioms Slow39.Local.w11_93
#check @Slow39.Local.w11_94
#print axioms Slow39.Local.w11_94
#check @Slow39.Local.w11_95
#print axioms Slow39.Local.w11_95
#check @Slow39.Local.w11_96
#print axioms Slow39.Local.w11_96
#check @Slow39.Local.w11_97
#print axioms Slow39.Local.w11_97
#check @Slow39.Local.w11_98
#print axioms Slow39.Local.w11_98
#check @Slow39.Local.w11_99
#print axioms Slow39.Local.w11_99
#check @Slow39.Local.w11_100
#print axioms Slow39.Local.w11_100
#check @Slow39.Local.w11_101
#print axioms Slow39.Local.w11_101
#check @Slow39.Local.w11_102
#print axioms Slow39.Local.w11_102
#check @Slow39.Local.w11_103
#print axioms Slow39.Local.w11_103
#check @Slow39.Local.w11_104
#print axioms Slow39.Local.w11_104
#check @Slow39.Local.w11_105
#print axioms Slow39.Local.w11_105
#check @Slow39.Local.w11_106
#print axioms Slow39.Local.w11_106
#check @Slow39.Local.w11_107
#print axioms Slow39.Local.w11_107
#check @Slow39.Local.w11_108
#print axioms Slow39.Local.w11_108
#check @Slow39.Local.w11_109
#print axioms Slow39.Local.w11_109
#check @Slow39.Local.w11_110
#print axioms Slow39.Local.w11_110
#check @Slow39.Local.w11_111
#print axioms Slow39.Local.w11_111
#check @Slow39.Local.w11_112
#print axioms Slow39.Local.w11_112
#check @Slow39.Local.w11_113
#print axioms Slow39.Local.w11_113
#check @Slow39.Local.w11_114
#print axioms Slow39.Local.w11_114
#check @Slow39.Local.w11_115
#print axioms Slow39.Local.w11_115
#check @Slow39.Local.w11_116
#print axioms Slow39.Local.w11_116
#check @Slow39.Local.w11_117
#print axioms Slow39.Local.w11_117
#check @Slow39.Local.w11_118
#print axioms Slow39.Local.w11_118
#check @Slow39.Local.w11_119
#print axioms Slow39.Local.w11_119
#check @Slow39.Local.w11_120
#print axioms Slow39.Local.w11_120
#check @Slow39.Local.w11_121
#print axioms Slow39.Local.w11_121
#check @Slow39.Local.w11_122
#print axioms Slow39.Local.w11_122
#check @Slow39.Local.w11_123
#print axioms Slow39.Local.w11_123
#check @Slow39.Local.w11_124
#print axioms Slow39.Local.w11_124
#check @Slow39.Local.w11_125
#print axioms Slow39.Local.w11_125
#check @Slow39.Local.w11_126
#print axioms Slow39.Local.w11_126
#check @Slow39.Local.w11_127
#print axioms Slow39.Local.w11_127
#check @Slow39.Local.w11_128
#print axioms Slow39.Local.w11_128
#check @Slow39.Local.w11_129
#print axioms Slow39.Local.w11_129
#check @Slow39.Local.w11_130
#print axioms Slow39.Local.w11_130
#check @Slow39.Local.w11_131
#print axioms Slow39.Local.w11_131
#check @Slow39.Local.w11_132
#print axioms Slow39.Local.w11_132
#check @Slow39.Local.w11_133
#print axioms Slow39.Local.w11_133
#check @Slow39.Local.w11_134
#print axioms Slow39.Local.w11_134
#check @Slow39.Local.w11_135
#print axioms Slow39.Local.w11_135
#check @Slow39.Local.w11_136
#print axioms Slow39.Local.w11_136
#check @Slow39.Local.w11_137
#print axioms Slow39.Local.w11_137
#check @Slow39.Local.w11_138
#print axioms Slow39.Local.w11_138
#check @Slow39.Local.w11_139
#print axioms Slow39.Local.w11_139
#check @Slow39.Local.w11_140
#print axioms Slow39.Local.w11_140
#check @Slow39.Local.w11_141
#print axioms Slow39.Local.w11_141
#check @Slow39.Local.w11_142
#print axioms Slow39.Local.w11_142
#check @Slow39.Local.w11_143
#print axioms Slow39.Local.w11_143
#check @Slow39.Local.w11_144
#print axioms Slow39.Local.w11_144
#check @Slow39.Local.w11_145
#print axioms Slow39.Local.w11_145
#check @Slow39.Local.w11_146
#print axioms Slow39.Local.w11_146
#check @Slow39.Local.w11_147
#print axioms Slow39.Local.w11_147
#check @Slow39.Local.w11_148
#print axioms Slow39.Local.w11_148
#check @Slow39.Local.w11_149
#print axioms Slow39.Local.w11_149
#check @Slow39.Local.w11_150
#print axioms Slow39.Local.w11_150
#check @Slow39.Local.w11_151
#print axioms Slow39.Local.w11_151
#check @Slow39.Local.w11_152
#print axioms Slow39.Local.w11_152
#check @Slow39.Local.w11_153
#print axioms Slow39.Local.w11_153
#check @Slow39.Local.w11_154
#print axioms Slow39.Local.w11_154
#check @Slow39.Local.w11_155
#print axioms Slow39.Local.w11_155
#check @Slow39.Local.w11_156
#print axioms Slow39.Local.w11_156
#check @Slow39.Local.w11_157
#print axioms Slow39.Local.w11_157
#check @Slow39.Local.w11_158
#print axioms Slow39.Local.w11_158
#check @Slow39.Local.w11_159
#print axioms Slow39.Local.w11_159
#check @Slow39.Local.w11_160
#print axioms Slow39.Local.w11_160
#check @Slow39.Local.w11_161
#print axioms Slow39.Local.w11_161
#check @Slow39.Local.w11_162
#print axioms Slow39.Local.w11_162
#check @Slow39.Local.w11_163
#print axioms Slow39.Local.w11_163
#check @Slow39.Local.w11_164
#print axioms Slow39.Local.w11_164
#check @Slow39.Local.w11_165
#print axioms Slow39.Local.w11_165
#check @Slow39.Local.w11_166
#print axioms Slow39.Local.w11_166
#check @Slow39.Local.w11_167
#print axioms Slow39.Local.w11_167
#check @Slow39.Local.w11_168
#print axioms Slow39.Local.w11_168
#check @Slow39.Local.w11_169
#print axioms Slow39.Local.w11_169
#check @Slow39.Local.w11_170
#print axioms Slow39.Local.w11_170
#check @Slow39.Local.w11_171
#print axioms Slow39.Local.w11_171
#check @Slow39.Local.w11_172
#print axioms Slow39.Local.w11_172
#check @Slow39.Local.w11_173
#print axioms Slow39.Local.w11_173
#check @Slow39.Local.w11_174
#print axioms Slow39.Local.w11_174
#check @Slow39.Local.w11_175
#print axioms Slow39.Local.w11_175
#check @Slow39.Local.w11_176
#print axioms Slow39.Local.w11_176
#check @Slow39.Local.w11_177
#print axioms Slow39.Local.w11_177
#check @Slow39.Local.w11_178
#print axioms Slow39.Local.w11_178
#check @Slow39.Local.w11_179
#print axioms Slow39.Local.w11_179
#check @Slow39.Local.w11_180
#print axioms Slow39.Local.w11_180
#check @Slow39.Local.w11_181
#print axioms Slow39.Local.w11_181
#check @Slow39.Local.w11_182
#print axioms Slow39.Local.w11_182
#check @Slow39.Local.w11_183
#print axioms Slow39.Local.w11_183
#check @Slow39.Local.w11_184
#print axioms Slow39.Local.w11_184
#check @Slow39.Local.w11_185
#print axioms Slow39.Local.w11_185
#check @Slow39.Local.w11_186
#print axioms Slow39.Local.w11_186
#check @Slow39.Local.w11_187
#print axioms Slow39.Local.w11_187
#check @Slow39.Local.w11_188
#print axioms Slow39.Local.w11_188
#check @Slow39.Local.w11_189
#print axioms Slow39.Local.w11_189
#check @Slow39.Local.w11_190
#print axioms Slow39.Local.w11_190
#check @Slow39.Local.w11_191
#print axioms Slow39.Local.w11_191
#check @Slow39.Local.w11_192
#print axioms Slow39.Local.w11_192
#check @Slow39.Local.w11_193
#print axioms Slow39.Local.w11_193
#check @Slow39.Local.w11_194
#print axioms Slow39.Local.w11_194
#check @Slow39.Local.w11_195
#print axioms Slow39.Local.w11_195
#check @Slow39.Local.w11_196
#print axioms Slow39.Local.w11_196
#check @Slow39.Local.w11_197
#print axioms Slow39.Local.w11_197
#check @Slow39.Local.w11_198
#print axioms Slow39.Local.w11_198
#check @Slow39.Local.w11_199
#print axioms Slow39.Local.w11_199
#check @Slow39.Local.w11_200
#print axioms Slow39.Local.w11_200
#check @Slow39.Local.w11_201
#print axioms Slow39.Local.w11_201
#check @Slow39.Local.w11_202
#print axioms Slow39.Local.w11_202
#check @Slow39.Local.w11_203
#print axioms Slow39.Local.w11_203
#check @Slow39.Local.w11_204
#print axioms Slow39.Local.w11_204
#check @Slow39.Local.w11_205
#print axioms Slow39.Local.w11_205
#check @Slow39.Local.w11_206
#print axioms Slow39.Local.w11_206
#check @Slow39.Local.w11_207
#print axioms Slow39.Local.w11_207
#check @Slow39.Local.w11_208
#print axioms Slow39.Local.w11_208
#check @Slow39.Local.w11_209
#print axioms Slow39.Local.w11_209
#check @Slow39.Local.w11_210
#print axioms Slow39.Local.w11_210
#check @Slow39.Local.w11_211
#print axioms Slow39.Local.w11_211
#check @Slow39.Local.w11_212
#print axioms Slow39.Local.w11_212
#check @Slow39.Local.w11_213
#print axioms Slow39.Local.w11_213
#check @Slow39.Local.w11_214
#print axioms Slow39.Local.w11_214
#check @Slow39.Local.w11_215
#print axioms Slow39.Local.w11_215
#check @Slow39.Local.w11_216
#print axioms Slow39.Local.w11_216
#check @Slow39.Local.w11_217
#print axioms Slow39.Local.w11_217
#check @Slow39.Local.w11_218
#print axioms Slow39.Local.w11_218
#check @Slow39.Local.w11_219
#print axioms Slow39.Local.w11_219
#check @Slow39.Local.w11_220
#print axioms Slow39.Local.w11_220
#check @Slow39.Local.w11_221
#print axioms Slow39.Local.w11_221
#check @Slow39.Local.w11_222
#print axioms Slow39.Local.w11_222
#check @Slow39.Local.w11_223
#print axioms Slow39.Local.w11_223
#check @Slow39.Local.w11_224
#print axioms Slow39.Local.w11_224
#check @Slow39.Local.w11_225
#print axioms Slow39.Local.w11_225
#check @Slow39.Local.w11_226
#print axioms Slow39.Local.w11_226
#check @Slow39.Local.w11_227
#print axioms Slow39.Local.w11_227
#check @Slow39.Local.w11_228
#print axioms Slow39.Local.w11_228
#check @Slow39.Local.w11_229
#print axioms Slow39.Local.w11_229
#check @Slow39.Local.w11_230
#print axioms Slow39.Local.w11_230
#check @Slow39.Local.w11_231
#print axioms Slow39.Local.w11_231
#check @Slow39.Local.w11_232
#print axioms Slow39.Local.w11_232
#check @Slow39.Local.w11_233
#print axioms Slow39.Local.w11_233
#check @Slow39.Local.w11_234
#print axioms Slow39.Local.w11_234
#check @Slow39.Local.w11_235
#print axioms Slow39.Local.w11_235
#check @Slow39.Local.w11_236
#print axioms Slow39.Local.w11_236
#check @Slow39.Local.w11_237
#print axioms Slow39.Local.w11_237
#check @Slow39.Local.w11_238
#print axioms Slow39.Local.w11_238
#check @Slow39.Local.w11_239
#print axioms Slow39.Local.w11_239
#check @Slow39.Local.w11_240
#print axioms Slow39.Local.w11_240
#check @Slow39.Local.w11_241
#print axioms Slow39.Local.w11_241
#check @Slow39.Local.w11_242
#print axioms Slow39.Local.w11_242
#check @Slow39.Local.w11_243
#print axioms Slow39.Local.w11_243
#check @Slow39.Local.w11_244
#print axioms Slow39.Local.w11_244
#check @Slow39.Local.w11_245
#print axioms Slow39.Local.w11_245
#check @Slow39.Local.w11_246
#print axioms Slow39.Local.w11_246
#check @Slow39.Local.w11_247
#print axioms Slow39.Local.w11_247
#check @Slow39.Local.w11_248
#print axioms Slow39.Local.w11_248
#check @Slow39.Local.w11_249
#print axioms Slow39.Local.w11_249
#check @Slow39.Local.w11_250
#print axioms Slow39.Local.w11_250
#check @Slow39.Local.w11_251
#print axioms Slow39.Local.w11_251
#check @Slow39.Local.w11_252
#print axioms Slow39.Local.w11_252
#check @Slow39.Local.w11_253
#print axioms Slow39.Local.w11_253
#check @Slow39.Local.w11_254
#print axioms Slow39.Local.w11_254
#check @Slow39.Local.w11_255
#print axioms Slow39.Local.w11_255
#check @Slow39.Local.w11_256
#print axioms Slow39.Local.w11_256
#check @Slow39.Local.w11_257
#print axioms Slow39.Local.w11_257
#check @Slow39.Local.w11_258
#print axioms Slow39.Local.w11_258
#check @Slow39.Local.w11_259
#print axioms Slow39.Local.w11_259
#check @Slow39.Local.w11_260
#print axioms Slow39.Local.w11_260
#check @Slow39.Local.w11_261
#print axioms Slow39.Local.w11_261
#check @Slow39.Local.w11_262
#print axioms Slow39.Local.w11_262
#check @Slow39.Local.w11_263
#print axioms Slow39.Local.w11_263
#check @Slow39.Local.w11_264
#print axioms Slow39.Local.w11_264
#check @Slow39.Local.w11_265
#print axioms Slow39.Local.w11_265
#check @Slow39.Local.w11_266
#print axioms Slow39.Local.w11_266
#check @Slow39.Local.w11_267
#print axioms Slow39.Local.w11_267
#check @Slow39.Local.w11_268
#print axioms Slow39.Local.w11_268
#check @Slow39.Local.w11_269
#print axioms Slow39.Local.w11_269
#check @Slow39.Local.w11_270
#print axioms Slow39.Local.w11_270
#check @Slow39.Local.w11_271
#print axioms Slow39.Local.w11_271
#check @Slow39.Local.w11_272
#print axioms Slow39.Local.w11_272
#check @Slow39.Local.w11_273
#print axioms Slow39.Local.w11_273
#check @Slow39.Local.w11_274
#print axioms Slow39.Local.w11_274
#check @Slow39.Local.w11_275
#print axioms Slow39.Local.w11_275
#check @Slow39.Local.w11_276
#print axioms Slow39.Local.w11_276
#check @Slow39.Local.w11_277
#print axioms Slow39.Local.w11_277
#check @Slow39.Local.w11_278
#print axioms Slow39.Local.w11_278
#check @Slow39.Local.w11_279
#print axioms Slow39.Local.w11_279
#check @Slow39.Local.w11_280
#print axioms Slow39.Local.w11_280
#check @Slow39.Local.w11_281
#print axioms Slow39.Local.w11_281
#check @Slow39.Local.w11_282
#print axioms Slow39.Local.w11_282
#check @Slow39.Local.w11_283
#print axioms Slow39.Local.w11_283
#check @Slow39.Local.w11_284
#print axioms Slow39.Local.w11_284
#check @Slow39.Local.w11_285
#print axioms Slow39.Local.w11_285
#check @Slow39.Local.w11_286
#print axioms Slow39.Local.w11_286
#check @Slow39.Local.w11_287
#print axioms Slow39.Local.w11_287
#check @Slow39.Local.w11_288
#print axioms Slow39.Local.w11_288
#check @Slow39.Local.w11_289
#print axioms Slow39.Local.w11_289
#check @Slow39.Local.w11_290
#print axioms Slow39.Local.w11_290
#check @Slow39.Local.w11_291
#print axioms Slow39.Local.w11_291
#check @Slow39.Local.w11_292
#print axioms Slow39.Local.w11_292
#check @Slow39.Local.w11_293
#print axioms Slow39.Local.w11_293
#check @Slow39.Local.w11_294
#print axioms Slow39.Local.w11_294
#check @Slow39.Local.w11_295
#print axioms Slow39.Local.w11_295
#check @Slow39.Local.w11_296
#print axioms Slow39.Local.w11_296
#check @Slow39.Local.w11_297
#print axioms Slow39.Local.w11_297
#check @Slow39.Local.w11_298
#print axioms Slow39.Local.w11_298
#check @Slow39.Local.w11_299
#print axioms Slow39.Local.w11_299
#check @Slow39.Local.w11_300
#print axioms Slow39.Local.w11_300
#check @Slow39.Local.w11_301
#print axioms Slow39.Local.w11_301
#check @Slow39.Local.w11_302
#print axioms Slow39.Local.w11_302
#check @Slow39.Local.w11_303
#print axioms Slow39.Local.w11_303
#check @Slow39.Local.w11_304
#print axioms Slow39.Local.w11_304
#check @Slow39.Local.w11_305
#print axioms Slow39.Local.w11_305
#check @Slow39.Local.w11_306
#print axioms Slow39.Local.w11_306
#check @Slow39.Local.w11_307
#print axioms Slow39.Local.w11_307
#check @Slow39.Local.w11_308
#print axioms Slow39.Local.w11_308
#check @Slow39.Local.w11_309
#print axioms Slow39.Local.w11_309
#check @Slow39.Local.w11_310
#print axioms Slow39.Local.w11_310
#check @Slow39.Local.w11_311
#print axioms Slow39.Local.w11_311
#check @Slow39.Local.w11_312
#print axioms Slow39.Local.w11_312
#check @Slow39.Local.w11_313
#print axioms Slow39.Local.w11_313
#check @Slow39.Local.w11_314
#print axioms Slow39.Local.w11_314
#check @Slow39.Local.w11_315
#print axioms Slow39.Local.w11_315
#check @Slow39.Local.w11_316
#print axioms Slow39.Local.w11_316
#check @Slow39.Local.w11_317
#print axioms Slow39.Local.w11_317
#check @Slow39.Local.w11_318
#print axioms Slow39.Local.w11_318
#check @Slow39.Local.w11_319
#print axioms Slow39.Local.w11_319
#check @Slow39.Local.w11_320
#print axioms Slow39.Local.w11_320
#check @Slow39.Local.w11_321
#print axioms Slow39.Local.w11_321
#check @Slow39.Local.w11_322
#print axioms Slow39.Local.w11_322
#check @Slow39.Local.w11_323
#print axioms Slow39.Local.w11_323
#check @Slow39.Local.w11_324
#print axioms Slow39.Local.w11_324
#check @Slow39.Local.w11_325
#print axioms Slow39.Local.w11_325
#check @Slow39.Local.w11_326
#print axioms Slow39.Local.w11_326
#check @Slow39.Local.w11_327
#print axioms Slow39.Local.w11_327
#check @Slow39.Local.w11_328
#print axioms Slow39.Local.w11_328
#check @Slow39.Local.w11_329
#print axioms Slow39.Local.w11_329
#check @Slow39.Local.w11_330
#print axioms Slow39.Local.w11_330
#check @Slow39.Local.w11_331
#print axioms Slow39.Local.w11_331
#check @Slow39.Local.w11_332
#print axioms Slow39.Local.w11_332
#check @Slow39.Local.w11_333
#print axioms Slow39.Local.w11_333
#check @Slow39.Local.w11_334
#print axioms Slow39.Local.w11_334
#check @Slow39.Local.w11_335
#print axioms Slow39.Local.w11_335
#check @Slow39.Local.w11_336
#print axioms Slow39.Local.w11_336
#check @Slow39.Local.w11_337
#print axioms Slow39.Local.w11_337
#check @Slow39.Local.w11_338
#print axioms Slow39.Local.w11_338
#check @Slow39.Local.w11_339
#print axioms Slow39.Local.w11_339
#check @Slow39.Local.w11_340
#print axioms Slow39.Local.w11_340
#check @Slow39.Local.w11_341
#print axioms Slow39.Local.w11_341
#check @Slow39.Local.w11_342
#print axioms Slow39.Local.w11_342
#check @Slow39.Local.w11_343
#print axioms Slow39.Local.w11_343
#check @Slow39.Local.w11_344
#print axioms Slow39.Local.w11_344
#check @Slow39.Local.w11_345
#print axioms Slow39.Local.w11_345
#check @Slow39.Local.w11_346
#print axioms Slow39.Local.w11_346
#check @Slow39.Local.w11_347
#print axioms Slow39.Local.w11_347
#check @Slow39.Local.w11_348
#print axioms Slow39.Local.w11_348
#check @Slow39.Local.w11_349
#print axioms Slow39.Local.w11_349
#check @Slow39.Local.w11_350
#print axioms Slow39.Local.w11_350
#check @Slow39.Local.w11_351
#print axioms Slow39.Local.w11_351
#check @Slow39.Local.w11_352
#print axioms Slow39.Local.w11_352
#check @Slow39.Local.w11_353
#print axioms Slow39.Local.w11_353
#check @Slow39.Local.w11_354
#print axioms Slow39.Local.w11_354
#check @Slow39.Local.w11_355
#print axioms Slow39.Local.w11_355
#check @Slow39.Local.w11_356
#print axioms Slow39.Local.w11_356
#check @Slow39.Local.w11_357
#print axioms Slow39.Local.w11_357
#check @Slow39.Local.w11_358
#print axioms Slow39.Local.w11_358
#check @Slow39.Local.w11_359
#print axioms Slow39.Local.w11_359
#check @Slow39.Local.w11_360
#print axioms Slow39.Local.w11_360
#check @Slow39.Local.w11_361
#print axioms Slow39.Local.w11_361
#check @Slow39.Local.w11_362
#print axioms Slow39.Local.w11_362
#check @Slow39.Local.w11_363
#print axioms Slow39.Local.w11_363
#check @Slow39.Local.w11_364
#print axioms Slow39.Local.w11_364
#check @Slow39.Local.w11_365
#print axioms Slow39.Local.w11_365
#check @Slow39.Local.w11_366
#print axioms Slow39.Local.w11_366
#check @Slow39.Local.w11_367
#print axioms Slow39.Local.w11_367
#check @Slow39.Local.w11_368
#print axioms Slow39.Local.w11_368
#check @Slow39.Local.w11_369
#print axioms Slow39.Local.w11_369
#check @Slow39.Local.w11_370
#print axioms Slow39.Local.w11_370
#check @Slow39.Local.w11_371
#print axioms Slow39.Local.w11_371
#check @Slow39.Local.w11_372
#print axioms Slow39.Local.w11_372
#check @Slow39.Local.w11_373
#print axioms Slow39.Local.w11_373
#check @Slow39.Local.w11_374
#print axioms Slow39.Local.w11_374
#check @Slow39.Local.w11_375
#print axioms Slow39.Local.w11_375
#check @Slow39.Local.w11_376
#print axioms Slow39.Local.w11_376
#check @Slow39.Local.w11_377
#print axioms Slow39.Local.w11_377
#check @Slow39.Local.w11_378
#print axioms Slow39.Local.w11_378
#check @Slow39.Local.w11_379
#print axioms Slow39.Local.w11_379
#check @Slow39.Local.w11_380
#print axioms Slow39.Local.w11_380
#check @Slow39.Local.w11_381
#print axioms Slow39.Local.w11_381
#check @Slow39.Local.w11_382
#print axioms Slow39.Local.w11_382
#check @Slow39.Local.w11_383
#print axioms Slow39.Local.w11_383
#check @Slow39.Local.w11_384
#print axioms Slow39.Local.w11_384
#check @Slow39.Local.w11_385
#print axioms Slow39.Local.w11_385
#check @Slow39.Local.w11_386
#print axioms Slow39.Local.w11_386
#check @Slow39.Local.w11_387
#print axioms Slow39.Local.w11_387
#check @Slow39.Local.w11_388
#print axioms Slow39.Local.w11_388
#check @Slow39.Local.w11_389
#print axioms Slow39.Local.w11_389
#check @Slow39.Local.w11_390
#print axioms Slow39.Local.w11_390
#check @Slow39.Local.w11_391
#print axioms Slow39.Local.w11_391
#check @Slow39.Local.w11_392
#print axioms Slow39.Local.w11_392
#check @Slow39.Local.w11_393
#print axioms Slow39.Local.w11_393
#check @Slow39.Local.w11_394
#print axioms Slow39.Local.w11_394
#check @Slow39.Local.w11_395
#print axioms Slow39.Local.w11_395
#check @Slow39.Local.w11_396
#print axioms Slow39.Local.w11_396
#check @Slow39.Local.w11_397
#print axioms Slow39.Local.w11_397
#check @Slow39.Local.w11_398
#print axioms Slow39.Local.w11_398
#check @Slow39.Local.w11_399
#print axioms Slow39.Local.w11_399
#check @Slow39.Local.w11_400
#print axioms Slow39.Local.w11_400
#check @Slow39.Local.w11_401
#print axioms Slow39.Local.w11_401
#check @Slow39.Local.w11_402
#print axioms Slow39.Local.w11_402
#check @Slow39.Local.w11_403
#print axioms Slow39.Local.w11_403
#check @Slow39.Local.w11_404
#print axioms Slow39.Local.w11_404
#check @Slow39.Local.w11_405
#print axioms Slow39.Local.w11_405
#check @Slow39.Local.w11_406
#print axioms Slow39.Local.w11_406
#check @Slow39.Local.w11_407
#print axioms Slow39.Local.w11_407
#check @Slow39.Local.w11_408
#print axioms Slow39.Local.w11_408
#check @Slow39.Local.w11_409
#print axioms Slow39.Local.w11_409
#check @Slow39.Local.w11_410
#print axioms Slow39.Local.w11_410
#check @Slow39.Local.w11_411
#print axioms Slow39.Local.w11_411
#check @Slow39.Local.w11_412
#print axioms Slow39.Local.w11_412
#check @Slow39.Local.w11_413
#print axioms Slow39.Local.w11_413
#check @Slow39.Local.w11_414
#print axioms Slow39.Local.w11_414
#check @Slow39.Local.w11_415
#print axioms Slow39.Local.w11_415
#check @Slow39.Local.w11_416
#print axioms Slow39.Local.w11_416
#check @Slow39.Local.w11_417
#print axioms Slow39.Local.w11_417
#check @Slow39.Local.w11_418
#print axioms Slow39.Local.w11_418
#check @Slow39.Local.w11_419
#print axioms Slow39.Local.w11_419
#check @Slow39.Local.w11_420
#print axioms Slow39.Local.w11_420
#check @Slow39.Local.w11_421
#print axioms Slow39.Local.w11_421
#check @Slow39.Local.w11_422
#print axioms Slow39.Local.w11_422
#check @Slow39.Local.w11_423
#print axioms Slow39.Local.w11_423
#check @Slow39.Local.w11_424
#print axioms Slow39.Local.w11_424
#check @Slow39.Local.w11_425
#print axioms Slow39.Local.w11_425
#check @Slow39.Local.w11_426
#print axioms Slow39.Local.w11_426
#check @Slow39.Local.w11_427
#print axioms Slow39.Local.w11_427
#check @Slow39.Local.w11_428
#print axioms Slow39.Local.w11_428
#check @Slow39.Local.w11_429
#print axioms Slow39.Local.w11_429
#check @Slow39.Local.w11_430
#print axioms Slow39.Local.w11_430
#check @Slow39.Local.w11_431
#print axioms Slow39.Local.w11_431
#check @Slow39.Local.w11_432
#print axioms Slow39.Local.w11_432
#check @Slow39.Local.w11_433
#print axioms Slow39.Local.w11_433
#check @Slow39.Local.w11_434
#print axioms Slow39.Local.w11_434
#check @Slow39.Local.w11_435
#print axioms Slow39.Local.w11_435
#check @Slow39.Local.w11_436
#print axioms Slow39.Local.w11_436
#check @Slow39.Local.w11_437
#print axioms Slow39.Local.w11_437
#check @Slow39.Local.w11_438
#print axioms Slow39.Local.w11_438
#check @Slow39.Local.w11_439
#print axioms Slow39.Local.w11_439
#check @Slow39.Local.w11_440
#print axioms Slow39.Local.w11_440
#check @Slow39.Local.w11_441
#print axioms Slow39.Local.w11_441
#check @Slow39.Local.w11_442
#print axioms Slow39.Local.w11_442
#check @Slow39.Local.w11_443
#print axioms Slow39.Local.w11_443
#check @Slow39.Local.w11_444
#print axioms Slow39.Local.w11_444
#check @Slow39.Local.w11_445
#print axioms Slow39.Local.w11_445
#check @Slow39.Local.w11_446
#print axioms Slow39.Local.w11_446
#check @Slow39.Local.w11_447
#print axioms Slow39.Local.w11_447
#check @Slow39.Local.w11_448
#print axioms Slow39.Local.w11_448
#check @Slow39.Local.w11_449
#print axioms Slow39.Local.w11_449
#check @Slow39.Local.w11_450
#print axioms Slow39.Local.w11_450
#check @Slow39.Local.w11_451
#print axioms Slow39.Local.w11_451
#check @Slow39.Local.w11_452
#print axioms Slow39.Local.w11_452
#check @Slow39.Local.w11_453
#print axioms Slow39.Local.w11_453
#check @Slow39.Local.w11_454
#print axioms Slow39.Local.w11_454
#check @Slow39.Local.w11_455
#print axioms Slow39.Local.w11_455
#check @Slow39.Local.w11_456
#print axioms Slow39.Local.w11_456
#check @Slow39.Local.w11_457
#print axioms Slow39.Local.w11_457
#check @Slow39.Local.w11_458
#print axioms Slow39.Local.w11_458
#check @Slow39.Local.w11_459
#print axioms Slow39.Local.w11_459
#check @Slow39.Local.w11_460
#print axioms Slow39.Local.w11_460
#check @Slow39.Local.w11_461
#print axioms Slow39.Local.w11_461
#check @Slow39.Local.w11_462
#print axioms Slow39.Local.w11_462
#check @Slow39.Local.w11_463
#print axioms Slow39.Local.w11_463
#check @Slow39.Local.w11_464
#print axioms Slow39.Local.w11_464
#check @Slow39.Local.w11_465
#print axioms Slow39.Local.w11_465
#check @Slow39.Local.w11_466
#print axioms Slow39.Local.w11_466
#check @Slow39.Local.w11_467
#print axioms Slow39.Local.w11_467
#check @Slow39.Local.w11_468
#print axioms Slow39.Local.w11_468
#check @Slow39.Local.w11_469
#print axioms Slow39.Local.w11_469
#check @Slow39.Local.w11_470
#print axioms Slow39.Local.w11_470
#check @Slow39.Local.w11_471
#print axioms Slow39.Local.w11_471
#check @Slow39.Local.w11_472
#print axioms Slow39.Local.w11_472
#check @Slow39.Local.w11_473
#print axioms Slow39.Local.w11_473
#check @Slow39.Local.w11_474
#print axioms Slow39.Local.w11_474
#check @Slow39.Local.w11_475
#print axioms Slow39.Local.w11_475
#check @Slow39.Local.w11_476
#print axioms Slow39.Local.w11_476
#check @Slow39.Local.w11_477
#print axioms Slow39.Local.w11_477
#check @Slow39.Local.w11_478
#print axioms Slow39.Local.w11_478
#check @Slow39.Local.w11_479
#print axioms Slow39.Local.w11_479
#check @Slow39.Local.w11_480
#print axioms Slow39.Local.w11_480
#check @Slow39.Local.w11_481
#print axioms Slow39.Local.w11_481
#check @Slow39.Local.w11_482
#print axioms Slow39.Local.w11_482
#check @Slow39.Local.w11_483
#print axioms Slow39.Local.w11_483
#check @Slow39.Local.w11_484
#print axioms Slow39.Local.w11_484
#check @Slow39.Local.w11_485
#print axioms Slow39.Local.w11_485
#check @Slow39.Local.w11_486
#print axioms Slow39.Local.w11_486
#check @Slow39.Local.w11_487
#print axioms Slow39.Local.w11_487
#check @Slow39.Local.w11_488
#print axioms Slow39.Local.w11_488
#check @Slow39.Local.w11_489
#print axioms Slow39.Local.w11_489
#check @Slow39.Local.w11_490
#print axioms Slow39.Local.w11_490
#check @Slow39.Local.w11_491
#print axioms Slow39.Local.w11_491
#check @Slow39.Local.w11_492
#print axioms Slow39.Local.w11_492
#check @Slow39.Local.w11_493
#print axioms Slow39.Local.w11_493
#check @Slow39.Local.w11_494
#print axioms Slow39.Local.w11_494
#check @Slow39.Local.w11_495
#print axioms Slow39.Local.w11_495
#check @Slow39.Local.w11_496
#print axioms Slow39.Local.w11_496
#check @Slow39.Local.w11_497
#print axioms Slow39.Local.w11_497
#check @Slow39.Local.w11_498
#print axioms Slow39.Local.w11_498
#check @Slow39.Local.w11_499
#print axioms Slow39.Local.w11_499
#check @Slow39.Local.w11_500
#print axioms Slow39.Local.w11_500
#check @Slow39.Local.w11_501
#print axioms Slow39.Local.w11_501
#check @Slow39.Local.w11_502
#print axioms Slow39.Local.w11_502
#check @Slow39.Local.w11_503
#print axioms Slow39.Local.w11_503
#check @Slow39.Local.w11_504
#print axioms Slow39.Local.w11_504
#check @Slow39.Local.w11_505
#print axioms Slow39.Local.w11_505
#check @Slow39.Local.w11_506
#print axioms Slow39.Local.w11_506
#check @Slow39.Local.w11_507
#print axioms Slow39.Local.w11_507
#check @Slow39.Local.w11_508
#print axioms Slow39.Local.w11_508
#check @Slow39.Local.w11_509
#print axioms Slow39.Local.w11_509
#check @Slow39.Local.w11_510
#print axioms Slow39.Local.w11_510
#check @Slow39.Local.w11_511
#print axioms Slow39.Local.w11_511
#check @Slow39.Local.w11_512
#print axioms Slow39.Local.w11_512
#check @Slow39.Local.w11_513
#print axioms Slow39.Local.w11_513
#check @Slow39.Local.w11_514
#print axioms Slow39.Local.w11_514
#check @Slow39.Local.w11_515
#print axioms Slow39.Local.w11_515
#check @Slow39.Local.w11_516
#print axioms Slow39.Local.w11_516
#check @Slow39.Local.w11_517
#print axioms Slow39.Local.w11_517
#check @Slow39.Local.w11_518
#print axioms Slow39.Local.w11_518
#check @Slow39.Local.w11_519
#print axioms Slow39.Local.w11_519
#check @Slow39.Local.w11_520
#print axioms Slow39.Local.w11_520
#check @Slow39.Local.w11_521
#print axioms Slow39.Local.w11_521
#check @Slow39.Local.w11_522
#print axioms Slow39.Local.w11_522
#check @Slow39.Local.w11_523
#print axioms Slow39.Local.w11_523
#check @Slow39.Local.w11_524
#print axioms Slow39.Local.w11_524
#check @Slow39.Local.w11_525
#print axioms Slow39.Local.w11_525
#check @Slow39.Local.w11_526
#print axioms Slow39.Local.w11_526
#check @Slow39.Local.w11_527
#print axioms Slow39.Local.w11_527
#check @Slow39.Local.w11_528
#print axioms Slow39.Local.w11_528
#check @Slow39.Local.w11_529
#print axioms Slow39.Local.w11_529
#check @Slow39.Local.w11_530
#print axioms Slow39.Local.w11_530
#check @Slow39.Local.w11_531
#print axioms Slow39.Local.w11_531
#check @Slow39.Local.w11_532
#print axioms Slow39.Local.w11_532
#check @Slow39.Local.w11_533
#print axioms Slow39.Local.w11_533
#check @Slow39.Local.w11_534
#print axioms Slow39.Local.w11_534
#check @Slow39.Local.w11_535
#print axioms Slow39.Local.w11_535
#check @Slow39.Local.w11_536
#print axioms Slow39.Local.w11_536
#check @Slow39.Local.w11_537
#print axioms Slow39.Local.w11_537
#check @Slow39.Local.w11_538
#print axioms Slow39.Local.w11_538
#check @Slow39.Local.w11_539
#print axioms Slow39.Local.w11_539
#check @Slow39.Local.w11_540
#print axioms Slow39.Local.w11_540
#check @Slow39.Local.w11_541
#print axioms Slow39.Local.w11_541
#check @Slow39.Local.w11_542
#print axioms Slow39.Local.w11_542
#check @Slow39.Local.w11_543
#print axioms Slow39.Local.w11_543
#check @Slow39.Local.w11_544
#print axioms Slow39.Local.w11_544
#check @Slow39.Local.w11_545
#print axioms Slow39.Local.w11_545
#check @Slow39.Local.w11_546
#print axioms Slow39.Local.w11_546
#check @Slow39.Local.w11_547
#print axioms Slow39.Local.w11_547
#check @Slow39.Local.w11_548
#print axioms Slow39.Local.w11_548
#check @Slow39.Local.w11_549
#print axioms Slow39.Local.w11_549
#check @Slow39.Local.w11_550
#print axioms Slow39.Local.w11_550
#check @Slow39.Local.w11_551
#print axioms Slow39.Local.w11_551
#check @Slow39.Local.w11_552
#print axioms Slow39.Local.w11_552
#check @Slow39.Local.w11_553
#print axioms Slow39.Local.w11_553
#check @Slow39.Local.w11_554
#print axioms Slow39.Local.w11_554
#check @Slow39.Local.w11_555
#print axioms Slow39.Local.w11_555
#check @Slow39.Local.w11_556
#print axioms Slow39.Local.w11_556
#check @Slow39.Local.w11_557
#print axioms Slow39.Local.w11_557
#check @Slow39.Local.w11_558
#print axioms Slow39.Local.w11_558
#check @Slow39.Local.w11_559
#print axioms Slow39.Local.w11_559
#check @Slow39.Local.w11_560
#print axioms Slow39.Local.w11_560
#check @Slow39.Local.w11_561
#print axioms Slow39.Local.w11_561
#check @Slow39.Local.w11_562
#print axioms Slow39.Local.w11_562
#check @Slow39.Local.w11_563
#print axioms Slow39.Local.w11_563
#check @Slow39.Local.w11_564
#print axioms Slow39.Local.w11_564
#check @Slow39.Local.w11_565
#print axioms Slow39.Local.w11_565
#check @Slow39.Local.w11_566
#print axioms Slow39.Local.w11_566
#check @Slow39.Local.w11_567
#print axioms Slow39.Local.w11_567
#check @Slow39.Local.w11_568
#print axioms Slow39.Local.w11_568
#check @Slow39.Local.w11_569
#print axioms Slow39.Local.w11_569
#check @Slow39.Local.w11_570
#print axioms Slow39.Local.w11_570
#check @Slow39.Local.w11_571
#print axioms Slow39.Local.w11_571
#check @Slow39.Local.w11_572
#print axioms Slow39.Local.w11_572
#check @Slow39.Local.w11_573
#print axioms Slow39.Local.w11_573
#check @Slow39.Local.w11_574
#print axioms Slow39.Local.w11_574
#check @Slow39.Local.w11_575
#print axioms Slow39.Local.w11_575
#check @Slow39.Local.w11_576
#print axioms Slow39.Local.w11_576
#check @Slow39.Local.w11_577
#print axioms Slow39.Local.w11_577
#check @Slow39.Local.w11_578
#print axioms Slow39.Local.w11_578
#check @Slow39.Local.w11_579
#print axioms Slow39.Local.w11_579
#check @Slow39.Local.w11_580
#print axioms Slow39.Local.w11_580
#check @Slow39.Local.w11_581
#print axioms Slow39.Local.w11_581
#check @Slow39.Local.w11_582
#print axioms Slow39.Local.w11_582
#check @Slow39.Local.w11_583
#print axioms Slow39.Local.w11_583
#check @Slow39.Local.w11_584
#print axioms Slow39.Local.w11_584
#check @Slow39.Local.w11_585
#print axioms Slow39.Local.w11_585
#check @Slow39.Local.w11_586
#print axioms Slow39.Local.w11_586
#check @Slow39.Local.w11_587
#print axioms Slow39.Local.w11_587
#check @Slow39.Local.w11_588
#print axioms Slow39.Local.w11_588
#check @Slow39.Local.w11_589
#print axioms Slow39.Local.w11_589
#check @Slow39.Local.w11_590
#print axioms Slow39.Local.w11_590
#check @Slow39.Local.w11_591
#print axioms Slow39.Local.w11_591
#check @Slow39.Local.w11_592
#print axioms Slow39.Local.w11_592
#check @Slow39.Local.w11_593
#print axioms Slow39.Local.w11_593
#check @Slow39.Local.w11_594
#print axioms Slow39.Local.w11_594
#check @Slow39.Local.w11_595
#print axioms Slow39.Local.w11_595
#check @Slow39.Local.w11_596
#print axioms Slow39.Local.w11_596
#check @Slow39.Local.w11_597
#print axioms Slow39.Local.w11_597
#check @Slow39.Local.w11_598
#print axioms Slow39.Local.w11_598
#check @Slow39.Local.w11_599
#print axioms Slow39.Local.w11_599
#check @Slow39.Local.w11_600
#print axioms Slow39.Local.w11_600
#check @Slow39.Local.w11_601
#print axioms Slow39.Local.w11_601
#check @Slow39.Local.w11_602
#print axioms Slow39.Local.w11_602
#check @Slow39.Local.w11_603
#print axioms Slow39.Local.w11_603
#check @Slow39.Local.w11_604
#print axioms Slow39.Local.w11_604
#check @Slow39.Local.w11_605
#print axioms Slow39.Local.w11_605
#check @Slow39.Local.w11_606
#print axioms Slow39.Local.w11_606
#check @Slow39.Local.w11_607
#print axioms Slow39.Local.w11_607
#check @Slow39.Local.w11_608
#print axioms Slow39.Local.w11_608
#check @Slow39.Local.w11_609
#print axioms Slow39.Local.w11_609
#check @Slow39.Local.w11_610
#print axioms Slow39.Local.w11_610
#check @Slow39.Local.w11_611
#print axioms Slow39.Local.w11_611
#check @Slow39.Local.w11_612
#print axioms Slow39.Local.w11_612
#check @Slow39.Local.w12_0
#print axioms Slow39.Local.w12_0
#check @Slow39.Local.w12_1
#print axioms Slow39.Local.w12_1
#check @Slow39.Local.w12_2
#print axioms Slow39.Local.w12_2
#check @Slow39.Local.w12_3
#print axioms Slow39.Local.w12_3
#check @Slow39.Local.w12_4
#print axioms Slow39.Local.w12_4
#check @Slow39.Local.w12_5
#print axioms Slow39.Local.w12_5
#check @Slow39.Local.w12_6
#print axioms Slow39.Local.w12_6
#check @Slow39.Local.w12_7
#print axioms Slow39.Local.w12_7
#check @Slow39.Local.w12_8
#print axioms Slow39.Local.w12_8
#check @Slow39.Local.w12_9
#print axioms Slow39.Local.w12_9
#check @Slow39.Local.w12_10
#print axioms Slow39.Local.w12_10
#check @Slow39.Local.w12_11
#print axioms Slow39.Local.w12_11
#check @Slow39.Local.w12_12
#print axioms Slow39.Local.w12_12
#check @Slow39.Local.w12_13
#print axioms Slow39.Local.w12_13
#check @Slow39.Local.w12_14
#print axioms Slow39.Local.w12_14
#check @Slow39.Local.w12_15
#print axioms Slow39.Local.w12_15
#check @Slow39.Local.w12_16
#print axioms Slow39.Local.w12_16
#check @Slow39.Local.w12_17
#print axioms Slow39.Local.w12_17
#check @Slow39.Local.w12_18
#print axioms Slow39.Local.w12_18
#check @Slow39.Local.w12_19
#print axioms Slow39.Local.w12_19
#check @Slow39.Local.w12_20
#print axioms Slow39.Local.w12_20
#check @Slow39.Local.w12_21
#print axioms Slow39.Local.w12_21
#check @Slow39.Local.w12_22
#print axioms Slow39.Local.w12_22
#check @Slow39.Local.w12_23
#print axioms Slow39.Local.w12_23
#check @Slow39.Local.w12_24
#print axioms Slow39.Local.w12_24
#check @Slow39.Local.w12_25
#print axioms Slow39.Local.w12_25
#check @Slow39.Local.w12_26
#print axioms Slow39.Local.w12_26
#check @Slow39.Local.w12_27
#print axioms Slow39.Local.w12_27
#check @Slow39.Local.w12_28
#print axioms Slow39.Local.w12_28
#check @Slow39.Local.w12_29
#print axioms Slow39.Local.w12_29
#check @Slow39.Local.w12_30
#print axioms Slow39.Local.w12_30
#check @Slow39.Local.w12_31
#print axioms Slow39.Local.w12_31
#check @Slow39.Local.w12_32
#print axioms Slow39.Local.w12_32
#check @Slow39.Local.w12_33
#print axioms Slow39.Local.w12_33
#check @Slow39.Local.w12_34
#print axioms Slow39.Local.w12_34
#check @Slow39.Local.w12_35
#print axioms Slow39.Local.w12_35
#check @Slow39.Local.w12_36
#print axioms Slow39.Local.w12_36
#check @Slow39.Local.w12_37
#print axioms Slow39.Local.w12_37
#check @Slow39.Local.w12_38
#print axioms Slow39.Local.w12_38
#check @Slow39.Local.w12_39
#print axioms Slow39.Local.w12_39
#check @Slow39.Local.w12_40
#print axioms Slow39.Local.w12_40
#check @Slow39.Local.w12_41
#print axioms Slow39.Local.w12_41
#check @Slow39.Local.w12_42
#print axioms Slow39.Local.w12_42
#check @Slow39.Local.w12_43
#print axioms Slow39.Local.w12_43
#check @Slow39.Local.w12_44
#print axioms Slow39.Local.w12_44
#check @Slow39.Local.w12_45
#print axioms Slow39.Local.w12_45
#check @Slow39.Local.w12_46
#print axioms Slow39.Local.w12_46
#check @Slow39.Local.w12_47
#print axioms Slow39.Local.w12_47
#check @Slow39.Local.w12_48
#print axioms Slow39.Local.w12_48
#check @Slow39.Local.w12_49
#print axioms Slow39.Local.w12_49
#check @Slow39.Local.w12_50
#print axioms Slow39.Local.w12_50
#check @Slow39.Local.w12_51
#print axioms Slow39.Local.w12_51
#check @Slow39.Local.w12_52
#print axioms Slow39.Local.w12_52
#check @Slow39.Local.w12_53
#print axioms Slow39.Local.w12_53
#check @Slow39.Local.w12_54
#print axioms Slow39.Local.w12_54
#check @Slow39.Local.w12_55
#print axioms Slow39.Local.w12_55
#check @Slow39.Local.w12_56
#print axioms Slow39.Local.w12_56
#check @Slow39.Local.w12_57
#print axioms Slow39.Local.w12_57
#check @Slow39.Local.w12_58
#print axioms Slow39.Local.w12_58
#check @Slow39.Local.w12_59
#print axioms Slow39.Local.w12_59
#check @Slow39.Local.w12_60
#print axioms Slow39.Local.w12_60
#check @Slow39.Local.w12_61
#print axioms Slow39.Local.w12_61
#check @Slow39.Local.w12_62
#print axioms Slow39.Local.w12_62
#check @Slow39.Local.w12_63
#print axioms Slow39.Local.w12_63
#check @Slow39.Local.w12_64
#print axioms Slow39.Local.w12_64
#check @Slow39.Local.w12_65
#print axioms Slow39.Local.w12_65
#check @Slow39.Local.w12_66
#print axioms Slow39.Local.w12_66
#check @Slow39.Local.w12_67
#print axioms Slow39.Local.w12_67
#check @Slow39.Local.w12_68
#print axioms Slow39.Local.w12_68
#check @Slow39.Local.w12_69
#print axioms Slow39.Local.w12_69
#check @Slow39.Local.w12_70
#print axioms Slow39.Local.w12_70
#check @Slow39.Local.w12_71
#print axioms Slow39.Local.w12_71
#check @Slow39.Local.w12_72
#print axioms Slow39.Local.w12_72
#check @Slow39.Local.w12_73
#print axioms Slow39.Local.w12_73
#check @Slow39.Local.w12_74
#print axioms Slow39.Local.w12_74
#check @Slow39.Local.w12_75
#print axioms Slow39.Local.w12_75
#check @Slow39.Local.w12_76
#print axioms Slow39.Local.w12_76
#check @Slow39.Local.w12_77
#print axioms Slow39.Local.w12_77
#check @Slow39.Local.w12_78
#print axioms Slow39.Local.w12_78
#check @Slow39.Local.w12_79
#print axioms Slow39.Local.w12_79
#check @Slow39.Local.w12_80
#print axioms Slow39.Local.w12_80
#check @Slow39.Local.w12_81
#print axioms Slow39.Local.w12_81
#check @Slow39.Local.w12_82
#print axioms Slow39.Local.w12_82
#check @Slow39.Local.w12_83
#print axioms Slow39.Local.w12_83
#check @Slow39.Local.w12_84
#print axioms Slow39.Local.w12_84
#check @Slow39.Local.w12_85
#print axioms Slow39.Local.w12_85
#check @Slow39.Local.w12_86
#print axioms Slow39.Local.w12_86
#check @Slow39.Local.w12_87
#print axioms Slow39.Local.w12_87
#check @Slow39.Local.w12_88
#print axioms Slow39.Local.w12_88
#check @Slow39.Local.w12_89
#print axioms Slow39.Local.w12_89
#check @Slow39.Local.w12_90
#print axioms Slow39.Local.w12_90
#check @Slow39.Local.w12_91
#print axioms Slow39.Local.w12_91
#check @Slow39.Local.w12_92
#print axioms Slow39.Local.w12_92
#check @Slow39.Local.w12_93
#print axioms Slow39.Local.w12_93
#check @Slow39.Local.w12_94
#print axioms Slow39.Local.w12_94
#check @Slow39.Local.w12_95
#print axioms Slow39.Local.w12_95
#check @Slow39.Local.w12_96
#print axioms Slow39.Local.w12_96
#check @Slow39.Local.w12_97
#print axioms Slow39.Local.w12_97
#check @Slow39.Local.w12_98
#print axioms Slow39.Local.w12_98
#check @Slow39.Local.w12_99
#print axioms Slow39.Local.w12_99
#check @Slow39.Local.w12_100
#print axioms Slow39.Local.w12_100
#check @Slow39.Local.w12_101
#print axioms Slow39.Local.w12_101
#check @Slow39.Local.w12_102
#print axioms Slow39.Local.w12_102
#check @Slow39.Local.w12_103
#print axioms Slow39.Local.w12_103
#check @Slow39.Local.w12_104
#print axioms Slow39.Local.w12_104
#check @Slow39.Local.w12_105
#print axioms Slow39.Local.w12_105
#check @Slow39.Local.w12_106
#print axioms Slow39.Local.w12_106
#check @Slow39.Local.w12_107
#print axioms Slow39.Local.w12_107
#check @Slow39.Local.w12_108
#print axioms Slow39.Local.w12_108
#check @Slow39.Local.w12_109
#print axioms Slow39.Local.w12_109
#check @Slow39.Local.w12_110
#print axioms Slow39.Local.w12_110
#check @Slow39.Local.w12_111
#print axioms Slow39.Local.w12_111
#check @Slow39.Local.w12_112
#print axioms Slow39.Local.w12_112
#check @Slow39.Local.w12_113
#print axioms Slow39.Local.w12_113
#check @Slow39.Local.w12_114
#print axioms Slow39.Local.w12_114
#check @Slow39.Local.w12_115
#print axioms Slow39.Local.w12_115
#check @Slow39.Local.w12_116
#print axioms Slow39.Local.w12_116
#check @Slow39.Local.w12_117
#print axioms Slow39.Local.w12_117
#check @Slow39.Local.w12_118
#print axioms Slow39.Local.w12_118
#check @Slow39.Local.w12_119
#print axioms Slow39.Local.w12_119
#check @Slow39.Local.w12_120
#print axioms Slow39.Local.w12_120
#check @Slow39.Local.w12_121
#print axioms Slow39.Local.w12_121
#check @Slow39.Local.w12_122
#print axioms Slow39.Local.w12_122
#check @Slow39.Local.w12_123
#print axioms Slow39.Local.w12_123
#check @Slow39.Local.w12_124
#print axioms Slow39.Local.w12_124
#check @Slow39.Local.w12_125
#print axioms Slow39.Local.w12_125
#check @Slow39.Local.w12_126
#print axioms Slow39.Local.w12_126
#check @Slow39.Local.w12_127
#print axioms Slow39.Local.w12_127
#check @Slow39.Local.w12_128
#print axioms Slow39.Local.w12_128
#check @Slow39.Local.w12_129
#print axioms Slow39.Local.w12_129
#check @Slow39.Local.w12_130
#print axioms Slow39.Local.w12_130
#check @Slow39.Local.w12_131
#print axioms Slow39.Local.w12_131
#check @Slow39.Local.w12_132
#print axioms Slow39.Local.w12_132
#check @Slow39.Local.w12_133
#print axioms Slow39.Local.w12_133
#check @Slow39.Local.w12_134
#print axioms Slow39.Local.w12_134
#check @Slow39.Local.w12_135
#print axioms Slow39.Local.w12_135
#check @Slow39.Local.w12_136
#print axioms Slow39.Local.w12_136
#check @Slow39.Local.w12_137
#print axioms Slow39.Local.w12_137
#check @Slow39.Local.w12_138
#print axioms Slow39.Local.w12_138
#check @Slow39.Local.w12_139
#print axioms Slow39.Local.w12_139
#check @Slow39.Local.w12_140
#print axioms Slow39.Local.w12_140
#check @Slow39.Local.w12_141
#print axioms Slow39.Local.w12_141
#check @Slow39.Local.w12_142
#print axioms Slow39.Local.w12_142
#check @Slow39.Local.w12_143
#print axioms Slow39.Local.w12_143
#check @Slow39.Local.w12_144
#print axioms Slow39.Local.w12_144
#check @Slow39.Local.w12_145
#print axioms Slow39.Local.w12_145
#check @Slow39.Local.w12_146
#print axioms Slow39.Local.w12_146
#check @Slow39.Local.w12_147
#print axioms Slow39.Local.w12_147
#check @Slow39.Local.w12_148
#print axioms Slow39.Local.w12_148
#check @Slow39.Local.w12_149
#print axioms Slow39.Local.w12_149
#check @Slow39.Local.w12_150
#print axioms Slow39.Local.w12_150
#check @Slow39.Local.w12_151
#print axioms Slow39.Local.w12_151
#check @Slow39.Local.w12_152
#print axioms Slow39.Local.w12_152
#check @Slow39.Local.w12_153
#print axioms Slow39.Local.w12_153
#check @Slow39.Local.w12_154
#print axioms Slow39.Local.w12_154
#check @Slow39.Local.w12_155
#print axioms Slow39.Local.w12_155
#check @Slow39.Local.w12_156
#print axioms Slow39.Local.w12_156
#check @Slow39.Local.w12_157
#print axioms Slow39.Local.w12_157
#check @Slow39.Local.w12_158
#print axioms Slow39.Local.w12_158
#check @Slow39.Local.w12_159
#print axioms Slow39.Local.w12_159
#check @Slow39.Local.w12_160
#print axioms Slow39.Local.w12_160
#check @Slow39.Local.w12_161
#print axioms Slow39.Local.w12_161
#check @Slow39.Local.w12_162
#print axioms Slow39.Local.w12_162
#check @Slow39.Local.w12_163
#print axioms Slow39.Local.w12_163
#check @Slow39.Local.w12_164
#print axioms Slow39.Local.w12_164
#check @Slow39.Local.w12_165
#print axioms Slow39.Local.w12_165
#check @Slow39.Local.w13_0
#print axioms Slow39.Local.w13_0
#check @Slow39.Local.w13_1
#print axioms Slow39.Local.w13_1
#check @Slow39.Local.w13_2
#print axioms Slow39.Local.w13_2
#check @Slow39.Local.w13_3
#print axioms Slow39.Local.w13_3
#check @Slow39.Local.w13_4
#print axioms Slow39.Local.w13_4
#check @Slow39.Local.w13_5
#print axioms Slow39.Local.w13_5
#check @Slow39.Local.w13_6
#print axioms Slow39.Local.w13_6
#check @Slow39.Local.w13_7
#print axioms Slow39.Local.w13_7
#check @Slow39.Local.w13_8
#print axioms Slow39.Local.w13_8
#check @Slow39.Local.w13_9
#print axioms Slow39.Local.w13_9
#check @Slow39.Local.w13_10
#print axioms Slow39.Local.w13_10
#check @Slow39.Local.w13_11
#print axioms Slow39.Local.w13_11
#check @Slow39.Local.w13_12
#print axioms Slow39.Local.w13_12
#check @Slow39.Local.w13_13
#print axioms Slow39.Local.w13_13
#check @Slow39.Local.w13_14
#print axioms Slow39.Local.w13_14
#check @Slow39.Local.w13_15
#print axioms Slow39.Local.w13_15
#check @Slow39.Local.w13_16
#print axioms Slow39.Local.w13_16
#check @Slow39.Local.w13_17
#print axioms Slow39.Local.w13_17
#check @Slow39.Local.w13_18
#print axioms Slow39.Local.w13_18
#check @Slow39.Local.w13_19
#print axioms Slow39.Local.w13_19
#check @Slow39.Local.pick
#print axioms Slow39.Local.pick
#check @Slow39.Local.picked
#print axioms Slow39.Local.picked
#check @Slow39.Local.Labelled.mem
#print axioms Slow39.Local.Labelled.mem
#check @Slow39.Local.Labelled.all
#print axioms Slow39.Local.Labelled.all
#check @Slow39.Local.pick_subset
#print axioms Slow39.Local.pick_subset
#check @Slow39.Local.minus
#print axioms Slow39.Local.minus
#check @Slow39.Local.Labelled.sdiff
#print axioms Slow39.Local.Labelled.sdiff
#check @Slow39.Local.Labelled.inter
#print axioms Slow39.Local.Labelled.inter
#check @Slow39.Local.pick_one
#print axioms Slow39.Local.pick_one
#check @Slow39.Local.Labelled.drop
#print axioms Slow39.Local.Labelled.drop
#check @Slow39.Local.allLt
#print axioms Slow39.Local.allLt
#check @Slow39.Local.extractLt
#print axioms Slow39.Local.extractLt
#check @Slow39.Local.atIdx
#print axioms Slow39.Local.atIdx
#check @Slow39.Local.same
#print axioms Slow39.Local.same
#check @Slow39.Local.shared
#print axioms Slow39.Local.shared
#check @Slow39.Local.relabel
#print axioms Slow39.Local.relabel
#check @Slow39.Two.other
#print axioms Slow39.Two.other
#check @Slow39.Two.stays
#print axioms Slow39.Two.stays
#check @Slow39.Two.removeOne
#print axioms Slow39.Two.removeOne
#check @Slow39.Two.removeGroup
#print axioms Slow39.Two.removeGroup
#check @Slow39.Wide
#print axioms Slow39.Wide
#check @Slow39.wide_of
#print axioms Slow39.wide_of
#check @Slow39.edgePush
#print axioms Slow39.edgePush
#check @Slow39.Before
#print axioms Slow39.Before
#check @Slow39.leafBound
#print axioms Slow39.leafBound
#check @Slow39.Two.endGain
#print axioms Slow39.Two.endGain
#check @Slow39.wideGain
#print axioms Slow39.wideGain
#check @Slow39.Local.book10
#print axioms Slow39.Local.book10
#check @Slow39.Local.eight12
#print axioms Slow39.Local.eight12
#check @Slow39.Local.seven12
#print axioms Slow39.Local.seven12
#check @Slow39.Local.twin12
#print axioms Slow39.Local.twin12
#check @Slow39.Local.Chain
#print axioms Slow39.Local.Chain
#check @Slow39.Local.Chain.sub
#print axioms Slow39.Local.Chain.sub
#check @Slow39.Local.Chain.join
#print axioms Slow39.Local.Chain.join
#check @Slow39.Local.chainOfTwo
#print axioms Slow39.Local.chainOfTwo
#check @Slow39.Local.LowTwelve
#print axioms Slow39.Local.LowTwelve
#check @Slow39.Local.Target
#print axioms Slow39.Local.Target
#check @Slow39.Local.Works
#print axioms Slow39.Local.Works
#check @Slow39.Local.Criteria
#print axioms Slow39.Local.Criteria
#check @Slow39.Local.decCriteria
#print axioms Slow39.Local.decCriteria
#check @Slow39.Local.here
#print axioms Slow39.Local.here
#check @Slow39.Local.high
#print axioms Slow39.Local.high
#check @Slow39.Local.Covered
#print axioms Slow39.Local.Covered
#check @Slow39.Local.emptyRow
#print axioms Slow39.Local.emptyRow
#check @Slow39.Local.link
#print axioms Slow39.Local.link
#check @Slow39.Local.useRow
#print axioms Slow39.Local.useRow
#check @Slow39.Local.row
#print axioms Slow39.Local.row
#check @Slow39.Local.universal
#print axioms Slow39.Local.universal
#check @Slow39.Two
#print axioms Slow39.Two
#check @Slow39.Free
#print axioms Slow39.Free
#check @Slow39.Legal
#print axioms Slow39.Legal
#check @Slow39.replies
#print axioms Slow39.replies
#check @Slow39.mem_replies
#print axioms Slow39.mem_replies
#check @Slow39.free_one
#print axioms Slow39.free_one
#check @Slow39.exists_reply
#print axioms Slow39.exists_reply
#check @Slow39.Legal.lt
#print axioms Slow39.Legal.lt
#check @Slow39.marks
#print axioms Slow39.marks
#check @Slow39.mem_marks
#print axioms Slow39.mem_marks
#check @Slow39.reply_set
#print axioms Slow39.reply_set
#check @Slow39.score
#print axioms Slow39.score
#check @Slow39.tri
#print axioms Slow39.tri
#check @Slow39.tau
#print axioms Slow39.tau
#check @Slow39.bound
#print axioms Slow39.bound
#check @Slow39.Book
#print axioms Slow39.Book
#check @Slow39.Question
#print axioms Slow39.Question
#check @Slow39.Baseline
#print axioms Slow39.Baseline
#check @Slow39.Local.old_arm_fail
#print axioms Slow39.Local.old_arm_fail
#check @Slow39.Local.old_cross
#print axioms Slow39.Local.old_cross
#check @Slow39.Local.correct_arm
#print axioms Slow39.Local.correct_arm
#check @Slow39.Local.correct_other
#print axioms Slow39.Local.correct_other
#check @Slow39.Local.tight_group
#print axioms Slow39.Local.tight_group
#check @Slow39.Local.tight_group_seven
#print axioms Slow39.Local.tight_group_seven
#check @Slow39.Local.mass
#print axioms Slow39.Local.mass
#check @Slow39.Local.Labelled.massEq
#print axioms Slow39.Local.Labelled.massEq
#check @Slow39.Local.Labelled.sub
#print axioms Slow39.Local.Labelled.sub
#check @Slow39.Local.ears
#print axioms Slow39.Local.ears
#check @Slow39.Local.decEars
#print axioms Slow39.Local.decEars
#check @Slow39.Local.toWide
#print axioms Slow39.Local.toWide
#check @Slow39.Local.eightWide
#print axioms Slow39.Local.eightWide
#check @Slow39.Local.sevenWide
#print axioms Slow39.Local.sevenWide
#check @Slow39.Local.bookPlain
#print axioms Slow39.Local.bookPlain
#check @Slow39.Local.hubBase
#print axioms Slow39.Local.hubBase
#check @Slow39.Local.Arm
#print axioms Slow39.Local.Arm
#check @Slow39.Local.part
#print axioms Slow39.Local.part
#check @Slow39.Local.decPart
#print axioms Slow39.Local.decPart
#check @Slow39.Local.Labelled.arm
#print axioms Slow39.Local.Labelled.arm
#check @Slow39.Local.twoArms
#print axioms Slow39.Local.twoArms
#check @Slow39.Local.untouchedArm
#print axioms Slow39.Local.untouchedArm
#check @Slow39.smallTarget
#print axioms Slow39.smallTarget
#check @Slow39.smallDone
#print axioms Slow39.smallDone
#check @Slow39.thirteen
#print axioms Slow39.thirteen
#check @Slow39.tenCase
#print axioms Slow39.tenCase
#check @Slow39.twelveCase
#print axioms Slow39.twelveCase
#check @Slow39.GameValue
#print axioms Slow39.GameValue
#check @Slow39.valueOK
#print axioms Slow39.valueOK
#check @Slow39.GameValue.compare
#print axioms Slow39.GameValue.compare
#check @Slow39.GameValue.unique
#print axioms Slow39.GameValue.unique
#check @Slow39.tau_interval
#print axioms Slow39.tau_interval
#check @Slow39.anyValue
#print axioms Slow39.anyValue
#check @Slow39.OnEdge
#print axioms Slow39.OnEdge
#check @Slow39.Tip
#print axioms Slow39.Tip
#check @Slow39.Tip.va
#print axioms Slow39.Tip.va
#check @Slow39.Tip.vb
#print axioms Slow39.Tip.vb
#check @Slow39.newTip
#print axioms Slow39.newTip
#check @Slow39.Two.size
#print axioms Slow39.Two.size
#check @Slow39.triangleTip
#print axioms Slow39.triangleTip
#check @Slow39.Tip.still
#print axioms Slow39.Tip.still
#check @Slow39.Pair
#print axioms Slow39.Pair
#check @Slow39.Pair.away
#print axioms Slow39.Pair.away
#check @Slow39.triangleAway
#print axioms Slow39.triangleAway
#check @Slow39.makePair
#print axioms Slow39.makePair
#check @Slow39.Two.away
#print axioms Slow39.Two.away
#check @Slow39.Two.pair
#print axioms Slow39.Two.pair
#check @Slow39.score.eq_1
#print axioms Slow39.score.eq_1
#check @Slow39.Two.base
#print axioms Slow39.Two.base
#check @Slow39.Two.grow
#print axioms Slow39.Two.grow
#check @Slow39.GameValue.lister
#print axioms Slow39.GameValue.lister
#check @Slow39.GameValue.painter
#print axioms Slow39.GameValue.painter
#check @Slow39.GameValue.empty
#print axioms Slow39.GameValue.empty
