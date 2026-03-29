%==================================================
% THM13_MIN_E_tuned.p
%==================================================

fof(type_3, axiom,
    ! [S,St] :
    (
      instanceOf(S,St)
      => slotType(St)
    )
).

fof(type_4, axiom,
    ! [S,St,St2] :
    (
      (instanceOf(S,St) & instanceOf(S,St2))
      => St = St2
    )
).

fof(type_5, axiom,
    PartOfST != HasPartST
).

fof(slot_8, axiom,
    ! [A,B,S] :
    (
      (slot_of(S,A) & slot_of(S,B))
      => A = B
    )
).

fof(slot_9, axiom,
    ! [A,B,S] :
    (
      (fills(A,S) & fills(B,S))
      => A = B
    )
).

fof(icen_2, axiom,
    ! [I,X,Y] :
    (
      (denotes(I,X) & denotes(I,Y))
      => X = Y
    )
).

fof(icen_3, axiom,
    ! [I,J,X] :
    (
      (denotes(I,X) & denotes(J,X))
      => I = J
    )
).

fof(type_6_fwd, axiom,
    ! [X,Y,T] :
    (
      continuant_part_of_at(X,Y,T)
      => ? [A,B,S] :
         (
           instanceOf(S,PartOfST)
           & slot_of(S,B)
           & fills(A,S)
           & denotes(A,X)
           & denotes(B,Y)
         )
    )
).

fof(type_6_bwd, axiom,
    ! [X,Y,T,A,B,S] :
    (
      (
        instanceOf(S,PartOfST)
        & slot_of(S,B)
        & fills(A,S)
        & denotes(A,X)
        & denotes(B,Y)
      )
      => continuant_part_of_at(X,Y,T)
    )
).

fof(new_thm13_1, axiom,
    ! [A,B,C] :
    (
      (
        ? [S1] :
          (
            instanceOf(S1,PartOfST)
            & slot_of(S1,B)
            & fills(A,S1)
          )
        &
        ? [S2] :
          (
            instanceOf(S2,PartOfST)
            & slot_of(S2,C)
            & fills(B,S2)
          )
      )
      => ? [S3] :
         (
           instanceOf(S3,PartOfST)
           & slot_of(S3,C)
           & fills(A,S3)
         )
    )
).

fof(thm_13, conjecture,
    ! [X,Y,Z,Tt] :
    (
      (continuant_part_of_at(X,Y,Tt) & continuant_part_of_at(Y,Z,Tt))
      => continuant_part_of_at(X,Z,Tt)
    )
).