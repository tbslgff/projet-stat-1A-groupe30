


#PISA_no_NA élimine les questions auxquelles les élèves français n'ont pas répondu
vars_all_NA <- apply(PISA_raw, 2, function(x) all(is.na(x)))

PISA_no_NA <- PISA_raw[, !vars_all_NA]

