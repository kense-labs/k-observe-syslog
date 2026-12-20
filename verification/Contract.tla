---- MODULE Contract ----
\* sync: f5e9b5ea135777e7894fe85ee0b14b63c409cfe2
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f5e9b5e
\* anchor accepted: verification/model.k:5@f5e9b5e
\* anchor post: verification/model.k:5@f5e9b5e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {11,14,20,23}
Observed == {11,14,20,23}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f5e9b5e
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
