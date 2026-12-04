# AWS-2190: audit logy RDS do CloudWatch

Priečinky kopírujú štruktúru `mono_infra/terraform/`. Každý súbor obsahuje iba to, čo treba pridať do súboru s rovnakým názvom v `mono_infra`.

## Ako to vložiť

Každý súbor má dve časti:

1. **Prvý riadok** (`enabled_cloudwatch_logs_exports ...`) vlož do RDS modulu pod `db_subnet_group_name`.
2. **Blok `module "..._audit_log_group"`** vlož pod koniec (`}`) toho RDS modulu.

`keplr/rds.tf` má 8 databáz. Dvojice v ňom idú v tomto poradí: riadok, potom log group, a tak ďalej pre každý modul.

## Zoznam

| Súbor v mono_infra/terraform | RDS modul | count |
|---|---|---|
| keplr/rds.tf | rds_keplr_alogic | prod |
| keplr/rds.tf | rds_keplr_compulink | prod |
| keplr/rds.tf | rds_keplr_crystalpm | prod |
| keplr/rds.tf | rds_keplr_rev360 | prod |
| keplr/rds.tf | rds_keplr_mve | prod |
| keplr/rds.tf | rds_keplr_eligibility | prod |
| keplr/rds.tf | rds_keplr_enc | prod (DB existuje aj v dev/stg, audit iba v prod) |
| keplr/rds.tf | rds_office_mate | prod |
| abb/rds_compulink.tf | compulink_db | prod |
| abb/rds_demo_new.tf | demo_db_new | prod |
| abb/rds_mve.tf | mve_db | prod |
| abb/rds_ondemand.tf | ondemand_db | prod |
| abb/rds_rev360.tf | rev360_db | prod |
| myeyedr/* | rds_alogic | prod |
| shared/rds_pattern.tf | pattern_db | var.pattern_rds |
| depoe/rds.tf | rds_compulink | bez count |
| nvi/* | rds_nvi | bez count |
| simoneye/* | rds_simoneye_compulink | bez count |
| veritas/* | rds_veritas_alogic | bez count |

`*` = presný názov súboru nepoznám, je to súbor, v ktorom je daný modul. Súbor v tomto repe je pomenovaný podľa modulu.

Vynechané: `uni-dev-masked-platform-instance-16-11-2026` (repo `rds_db_clones`, excluded).

## Kontrola v plane
Pri každej databáze má byť **update in-place** clustra a **create** log group. Nikde nesmie byť `destroy` ani `must be replaced`.
