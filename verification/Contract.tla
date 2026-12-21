---- MODULE Contract ----
\* sync: 23123d98f46c18b9bb5e8de6ea4f7b21bd330fba
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@23123d9
\* anchor accepted: verification/model.k:5@23123d9
\* anchor post: verification/model.k:5@23123d9
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6,8,10,12,14,16,18}
Observed == {2,4,6,8,10,12,14,16,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@23123d9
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
