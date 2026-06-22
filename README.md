# Contraceptive Use and Generalized Linear Models

Progetto realizzato in SAS sull’analisi dell’uso di contraccettivi attraverso modelli lineari generalizzati binomiali.

## Autori

* Giovanni Giacomo Cerasoli
* Alessandro Ricchebono
* Matteo Tacchella

## Dataset e obiettivo

Il dataset contiene dati aggregati relativi a **1.607 donne sposate e fertili**.

Le variabili considerate sono:

```r
age
education
wantsMore
using
notUsing
```

La variabile risposta rappresenta l’utilizzo di contraccettivi:

```r
using    = numero di donne che usano contraccettivi
notUsing = numero di donne che non usano contraccettivi
total    = using + notUsing
```

L’obiettivo è stimare la probabilità di utilizzo di contraccettivi in funzione di età, livello di istruzione e desiderio di avere altri figli.

## Modelli stimati

Sono stati confrontati modelli binomiali con diverse funzioni di collegamento:

```r
logit
probit
complementary log-log
```

Per il modello logit sono state inoltre confrontate due parametrizzazioni:

```r
param = ref
param = effect
```

Gli odds ratio risultano invariati rispetto alla parametrizzazione adottata.

## Risultati principali

Il modello con link **complementary log-log** risulta il migliore tra quelli confrontati secondo i principali criteri di adattamento:

```r
AIC CLL    = 110.74
AIC Logit  = 113.43
AIC Probit = 114.59
```

L’utilizzo di contraccettivi aumenta con l’età:

```r
Age 25-29 vs <25  -> OR = 1.476
Age 30-39 vs <25  -> OR = 2.481
Age 40-49 vs <25  -> OR = 3.285
```

Anche istruzione e intenzione di non avere altri figli risultano associate a una maggiore probabilità di utilizzo:

```r
High education vs low -> OR = 1.384
Does not want more children -> OR = 2.300
```

## Conclusioni

L’uso di contraccettivi risulta maggiormente associato all’età e al desiderio di non avere ulteriori figli. Anche il livello di istruzione mostra un effetto positivo.

Tra i modelli confrontati, il modello complementary log-log offre il miglior adattamento ai dati, pur con risultati complessivamente coerenti rispetto ai modelli logit e probit.

