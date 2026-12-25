_ :
# merge a list of attrsets
with builtins;
let
# check that it isn't a derivation
# basically lib.isDerivation
isDrv = val : val ? type && val.type == "derivation";
mergeTwo = lhs: rhs:
   lhs // rhs // (mapAttrs (name: rVal:
     let
       hasLeft = hasAttr name lhs;
       lVal = lhs.${name};
     in
     if !hasLeft then rVal
     else if isAttrs lVal && isAttrs rVal
          && !isDrv lVal
          && !isDrv rVal then
       mergeTwo lVal rVal
     else if (isList lVal && isList rVal) then
       lVal ++ rVal
     else if (isString lVal && isString rVal) then
       if lVal == "" then rVal
       else if rVal == "" then lVal
       else "${lVal}\n${rVal}"
     else
       throw "cannot merge ${name} : ${lVal} and ${rVal}"
   ) rhs);
in
{
  # the merge function
  lib.merge = list: foldl' mergeTwo { } list;
}
