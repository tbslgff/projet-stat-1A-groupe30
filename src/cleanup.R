


#PISA_no_NA élimine les questions auxquelles les élèves français n'ont pas répondu
vars_all_NA <- apply(PISA_raw, 2, function(x) all(is.na(x)))

PISA_no_NA <- PISA_raw[, !vars_all_NA]


#Sélection de variables pertinentes
vars <- c('CNTSTUID', 'ST004D01T', 'ST295Q02JA')

#Ajout des variables ST307Q01JA -> ST307Q10JA qui concernent le rapport au travail, à l'effort et à la curiosité.
#                 et ST309Q01JA -> ST309Q10JA
#                 et ST301Q01JA -> ST301Q10JA
for (i in 1:9) {
  v = paste(paste('ST307Q0', as.character(i), sep = ''), 'JA', sep = '')
  vars <- append(vars, v)
}
vars <-append(vars, 'ST307Q10JA')

for (i in 1:9) {
  v = paste(paste('ST309Q0', as.character(i), sep = ''), 'JA', sep = '')
  vars <- append(vars, v)
}
vars <-append(vars, 'ST309Q10JA')

for (i in 1:9) {
  v = paste(paste('ST301Q0', as.character(i), sep = ''), 'JA', sep = '')
  vars <- append(vars, v)
}
vars <-append(vars, 'ST301Q10JA')

vars <- append(vars, 'ST059Q01TA')
vars <- append(vars, 'ST059Q02TA')
vars <- append(vars, 'ST059Q01TA')
vars <- append(vars, 'ST296Q01JA')
vars <- append(vars, 'ST296Q04JA')


#Ajout des variables ST268Q01JA -> ST268Q09JA qui concernent les goûts et facilités dans les différentes matières
for (i in 1:9) {
  v = paste(paste('ST268Q0', as.character(i), sep = ''), 'JA', sep = '')
  vars <- append(vars, v)
}

#Ajout des variables ST290Q01WA -> ST290Q09WA qui indiquent à quels point les élèves sont confiants face à certains problèmes de maths
#                 et ST291Q01JA -> ST291Q10JA
for (i in 1:9) {
  v = paste(paste('ST290Q0', as.character(i), sep = ''), 'WA', sep = '')
  vars <- append(vars, v)
}
for (i in 1:9) {
  v = paste(paste('ST291Q0', as.character(i), sep = ''), 'JA', sep = '')
  vars <- append(vars, v)
}
vars <- append(vars, 'ST291Q10JA')

#Ajout des variables ST289Q01WA/JA -> ST289Q14WA/JA qui indiquent à quel point les élèves sont familiers avec certaines notions en maths
for (i in 1:9) {
  v <- paste(paste('ST289Q0', as.character(i), sep = ''), 'JA', sep = '')
  vars <- append(vars, v)
  v = paste(paste('ST289Q0', as.character(i), sep = ''), 'WA', sep = '')
  vars <- append(vars, v)
}
vars <- append(vars, 'ST289Q10WA')
vars <- append(vars, 'ST289Q11WA')
vars <- append(vars, 'ST289Q14JA')

#Ajout des variables ST289Q01WA/JA -> ST289Q14WA/JA qui indiquent à quel point les élèves sont impliqués en maths
for (i in 1:9) {
  v = paste(paste('ST293Q0', as.character(i), sep = ''), 'JA', sep = '')
  vars <- append(vars, v)
}

#Ajout des variables ST292Q01JA -> ST292Q06JA qui indiquent à quel point les élèves souffrent des maths
for (i in 1:6) {
  v = paste(paste('ST292Q0', as.character(i), sep = ''), 'JA', sep = '')
  vars <- append(vars, v)
}

#Ajout des variables ST334Q01JA -> ST334Q10JA - créativité
for (i in 1:9) {
  v = paste(paste('ST334Q0', as.character(i), sep = ''), 'JA', sep = '')
  vars <- append(vars, v)
}
vars <- append(vars, 'ST334Q10JA')

#Ajout des variables ST340Q01JA -> ST340Q10JA - créativité/problem solving
for (i in 1:9) {
  v = paste(paste('ST340Q0', as.character(i), sep = ''), 'JA', sep = '')
  vars <- append(vars, v)
}
vars <- append(vars, 'ST340Q10JA')

#Ajout des variables WB166Q01HA -> WB166Q04HA - ressentis sur le dernier cours de maths
for (i in 1:4) {
  v = paste(paste('WB166Q0', as.character(i), sep = ''), 'HA', sep = '')
  vars <- append(vars, v)
}

vars <- append(vars, 'AGE')
vars <- append(vars, 'MATHPREF')
vars <- append(vars, 'MATHEASE')
vars <- append(vars, 'MATHMOT')
vars <- append(vars, 'PERSEVAGR')
vars <- append(vars, 'CURIOAGR')
vars <- append(vars, 'FAMCON')
vars <- append(vars, 'ANXMAT')
vars <- append(vars, 'MATHPERS')
vars <- append(vars, 'CREATOP')
vars <- append(vars, 'IMAGINE')

#Ajout des plausible values (estimation du niveau de l'élève dans différents domaines des maths)
for (i in 1:10) {
  v = paste(paste('PV', as.character(i), sep = ''), 'MATH', sep = '')
  vars <- append(vars, v)
}

#Ajout des plausible values (estimation du niveau de l'élève dans différents domaines des sciences)
for (i in 1:10) {
  v = paste(paste('PV', as.character(i), sep = ''), 'SCIE', sep = '')
  vars <- append(vars, v)
}

#Ajout des plausible values (estimation du niveau en maths-change and relationships)
for (i in 1:10) {
  v = paste(paste('PV', as.character(i), sep = ''), 'MCCR', sep = '')
  vars <- append(vars, v)
}

#Ajout des plausible values (estimation du niveau en maths-quantity)
for (i in 1:10) {
  v = paste(paste('PV', as.character(i), sep = ''), 'MCQN', sep = '')
  vars <- append(vars, v)
}

#Ajout des plausible values (estimation du niveau en maths-space and shapes)
for (i in 1:10) {
  v = paste(paste('PV', as.character(i), sep = ''), 'MCSS', sep = '')
  vars <- append(vars, v)
}

#Ajout des plausible values (estimation du niveau en maths-uncertainty and data)
for (i in 1:10) {
  v = paste(paste('PV', as.character(i), sep = ''), 'MCUD', sep = '')
  vars <- append(vars, v)
}

#Ajout des plausible values (estimation du niveau en maths-employing mathematical concepts, facts, and procedures)
for (i in 1:10) {
  v = paste(paste('PV', as.character(i), sep = ''), 'MPEMP', sep = '')
  vars <- append(vars, v)
}

#Ajout des plausible values (estimation du niveau en maths-formulating situations mathematically)
for (i in 1:10) {
  v = paste(paste('PV', as.character(i), sep = ''), 'MPFS', sep = '')
  vars <- append(vars, v)
}

#Ajout des plausible values (estimation du niveau en maths-interpreting, applying and evaluating mathematical outcomes)
for (i in 1:10) {
  v = paste(paste('PV', as.character(i), sep = ''), 'MPIN', sep = '')
  vars <- append(vars, v)
}

#Ajout des plausible values (estimation du niveau en maths-reasoning)
for (i in 1:10) {
  v = paste(paste('PV', as.character(i), sep = ''), 'MPRE', sep = '')
  vars <- append(vars, v)
}
#WB156Q01HA how many close friends do you have
#WB158Q01HA How many days a week do you usually spend time with your friends right after school? 
vsocialisation=c('WB156Q01HA','WB158Q01HA')
length(vars)

PISA_216 <- PISA_no_NA[, intersect(vars, names(PISA_no_NA))]


