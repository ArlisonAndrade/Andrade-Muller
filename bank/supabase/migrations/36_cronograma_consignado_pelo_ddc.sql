-- 36 — Cronograma do consignado refeito pelo Documento Descritivo de Crédito.
--
-- O Arlison adiantou as parcelas 71 e 72 em 02/12/2026 e o valor do painel não
-- bateu com o do banco: ele pagou R$ 1.926,04 e o painel pedia R$ 4.616,38.
-- Causa: o cronograma tinha sido gerado por Price a partir de um principal
-- estimado (a amortização da 1ª parcela saía R$ 909,28 com R$ 1.444,90 de
-- juros, contra R$ 2.304,86 e R$ 45,14 do contrato real), e a parcela estava
-- R$ 2.354,18 em vez de R$ 2.350,00.
--
-- Agora as 72 linhas vêm do DDC emitido em 02/12/2026 (72 parcelas de
-- R$ 2.350,00, 1ª em 02/08/2026, última em 02/07/2032, taxa efetiva
-- 1,3311% a.m.):
--   * `valor_parcela`      = R$ 2.350,00, o que sai na folha;
--   * `valor_amortizacao`  = o "saldo devedor D0" da parcela, ou seja quanto
--                            custa quitá-la hoje — é o que o painel usa como
--                            principal em aberto (soma das abertas = os
--                            R$ 103.599,13 de "dívida para liquidação" do DDC)
--                            e o que o botão "Adiantar" cobra;
--   * `valor_juros`        = R$ 2.350,00 - D0, o desconto que se ganha ao
--                            adiantar (foi assim nas 71 e 72: pagou 969,39 e
--                            956,65, com 1.380,61 e 1.393,35 de desconto).
--
-- Pagas até aqui: 1 a 4 no desconto em folha, 5 vencendo em 02/12 (o DDC foi
-- emitido antes do processamento da folha e ainda a mostra em aberto; o débito
-- automático a baixa no mesmo dia) e 71 e 72 adiantadas em 02/12.

update dividas
   set taxa_juros_mensal = 1.3311
 where descricao = 'Empréstimo Santander';

update parcelas_divida p
   set valor_parcela = v.parcela,
       valor_amortizacao = v.amortizacao,
       valor_juros = v.juros,
       data_vencimento = v.vencimento,
       paga = v.paga,
       paga_em = v.paga_em,
       valor_pago_efetivo = v.pago,
       adiantada = v.adiantada
  from (values
  (1, date '2026-08-02', 2350.00, 2350.00, 0.00, true, date '2026-08-03', 2350.00, false),
  (2, date '2026-09-02', 2350.00, 2350.00, 0.00, true, date '2026-09-02', 2350.00, false),
  (3, date '2026-10-02', 2350.00, 2350.00, 0.00, true, date '2026-10-02', 2350.00, false),
  (4, date '2026-11-02', 2350.00, 2350.00, 0.00, true, date '2026-11-03', 2350.00, false),
  (5, date '2026-12-02', 2350.00, 2350.00, 0.00, true, date '2026-12-02', 2350.00, false),
  (6, date '2027-01-02', 2350.00, 2318.11, 31.89, false, null, null, false),
  (7, date '2027-02-02', 2350.00, 2286.65, 63.35, false, null, null, false),
  (8, date '2027-03-02', 2350.00, 2258.60, 91.40, false, null, null, false),
  (9, date '2027-04-02', 2350.00, 2227.95, 122.05, false, null, null, false),
  (10, date '2027-05-02', 2350.00, 2198.68, 151.32, false, null, null, false),
  (11, date '2027-06-02', 2350.00, 2168.85, 181.15, false, null, null, false),
  (12, date '2027-07-02', 2350.00, 2140.36, 209.64, false, null, null, false),
  (13, date '2027-08-02', 2350.00, 2111.31, 238.69, false, null, null, false),
  (14, date '2027-09-02', 2350.00, 2082.66, 267.34, false, null, null, false),
  (15, date '2027-10-02', 2350.00, 2055.30, 294.70, false, null, null, false),
  (16, date '2027-11-02', 2350.00, 2027.41, 322.59, false, null, null, false),
  (17, date '2027-12-02', 2350.00, 2000.77, 349.23, false, null, null, false),
  (18, date '2028-01-02', 2350.00, 1973.62, 376.38, false, null, null, false),
  (19, date '2028-02-02', 2350.00, 1946.84, 403.16, false, null, null, false),
  (20, date '2028-03-02', 2350.00, 1922.11, 427.89, false, null, null, false),
  (21, date '2028-04-02', 2350.00, 1896.03, 453.97, false, null, null, false),
  (22, date '2028-05-02', 2350.00, 1871.12, 478.88, false, null, null, false),
  (23, date '2028-06-02', 2350.00, 1845.73, 504.27, false, null, null, false),
  (24, date '2028-07-02', 2350.00, 1821.48, 528.52, false, null, null, false),
  (25, date '2028-08-02', 2350.00, 1796.76, 553.24, false, null, null, false),
  (26, date '2028-09-02', 2350.00, 1772.38, 577.62, false, null, null, false),
  (27, date '2028-10-02', 2350.00, 1749.10, 600.90, false, null, null, false),
  (28, date '2028-11-02', 2350.00, 1725.36, 624.64, false, null, null, false),
  (29, date '2028-12-02', 2350.00, 1702.69, 647.31, false, null, null, false),
  (30, date '2029-01-02', 2350.00, 1679.59, 670.41, false, null, null, false),
  (31, date '2029-02-02', 2350.00, 1656.79, 693.21, false, null, null, false),
  (32, date '2029-03-02', 2350.00, 1636.47, 713.53, false, null, null, false),
  (33, date '2029-04-02', 2350.00, 1614.26, 735.74, false, null, null, false),
  (34, date '2029-05-02', 2350.00, 1593.06, 756.94, false, null, null, false),
  (35, date '2029-06-02', 2350.00, 1571.44, 778.56, false, null, null, false),
  (36, date '2029-07-02', 2350.00, 1550.80, 799.20, false, null, null, false),
  (37, date '2029-08-02', 2350.00, 1529.75, 820.25, false, null, null, false),
  (38, date '2029-09-02', 2350.00, 1508.99, 841.01, false, null, null, false),
  (39, date '2029-10-02', 2350.00, 1489.17, 860.83, false, null, null, false),
  (40, date '2029-11-02', 2350.00, 1468.96, 881.04, false, null, null, false),
  (41, date '2029-12-02', 2350.00, 1449.66, 900.34, false, null, null, false),
  (42, date '2030-01-02', 2350.00, 1429.99, 920.01, false, null, null, false),
  (43, date '2030-02-02', 2350.00, 1410.58, 939.42, false, null, null, false),
  (44, date '2030-03-02', 2350.00, 1393.28, 956.72, false, null, null, false),
  (45, date '2030-04-02', 2350.00, 1374.37, 975.63, false, null, null, false),
  (46, date '2030-05-02', 2350.00, 1356.32, 993.68, false, null, null, false),
  (47, date '2030-06-02', 2350.00, 1337.91, 1012.09, false, null, null, false),
  (48, date '2030-07-02', 2350.00, 1320.34, 1029.66, false, null, null, false),
  (49, date '2030-08-02', 2350.00, 1302.42, 1047.58, false, null, null, false),
  (50, date '2030-09-02', 2350.00, 1284.74, 1065.26, false, null, null, false),
  (51, date '2030-10-02', 2350.00, 1267.87, 1082.13, false, null, null, false),
  (52, date '2030-11-02', 2350.00, 1250.66, 1099.34, false, null, null, false),
  (53, date '2030-12-02', 2350.00, 1234.23, 1115.77, false, null, null, false),
  (54, date '2031-01-02', 2350.00, 1217.48, 1132.52, false, null, null, false),
  (55, date '2031-02-02', 2350.00, 1200.96, 1149.04, false, null, null, false),
  (56, date '2031-03-02', 2350.00, 1186.23, 1163.77, false, null, null, false),
  (57, date '2031-04-02', 2350.00, 1170.13, 1179.87, false, null, null, false),
  (58, date '2031-05-02', 2350.00, 1154.76, 1195.24, false, null, null, false),
  (59, date '2031-06-02', 2350.00, 1139.09, 1210.91, false, null, null, false),
  (60, date '2031-07-02', 2350.00, 1124.13, 1225.87, false, null, null, false),
  (61, date '2031-08-02', 2350.00, 1108.87, 1241.13, false, null, null, false),
  (62, date '2031-09-02', 2350.00, 1093.82, 1256.18, false, null, null, false),
  (63, date '2031-10-02', 2350.00, 1079.45, 1270.55, false, null, null, false),
  (64, date '2031-11-02', 2350.00, 1064.80, 1285.20, false, null, null, false),
  (65, date '2031-12-02', 2350.00, 1050.82, 1299.18, false, null, null, false),
  (66, date '2032-01-02', 2350.00, 1036.56, 1313.44, false, null, null, false),
  (67, date '2032-02-02', 2350.00, 1022.49, 1327.51, false, null, null, false),
  (68, date '2032-03-02', 2350.00, 1009.50, 1340.50, false, null, null, false),
  (69, date '2032-04-02', 2350.00, 995.80, 1354.20, false, null, null, false),
  (70, date '2032-05-02', 2350.00, 982.72, 1367.28, false, null, null, false),
  (71, date '2032-06-02', 2350.00, 969.39, 1380.61, true, date '2026-12-02', 969.39, true),
  (72, date '2032-07-02', 2350.00, 956.65, 1393.35, true, date '2026-12-02', 956.65, true)
) as v(numero, vencimento, parcela, amortizacao, juros, paga, paga_em, pago, adiantada)
  join dividas d on d.descricao = 'Empréstimo Santander'
 where p.divida_id = d.id and p.numero = v.numero;

-- Agregado na mesma conta de sincronizarAgregado (lib/bank/dividas-automaticas.ts):
-- pago = soma do efetivamente pago; total = pago + nominal das abertas.
update dividas d
   set valor_pago = x.pago,
       valor_total = x.pago + x.restante,
       parcelas_total = x.total,
       parcelas_pagas = x.pagas,
       data_vencimento_proxima = x.proxima,
       quitada = x.pagas = x.total
  from (
    select p.divida_id,
           round(coalesce(sum(p.valor_pago_efetivo) filter (where p.paga), 0), 2) as pago,
           round(coalesce(sum(p.valor_parcela) filter (where not p.paga), 0), 2) as restante,
           count(*) as total,
           count(*) filter (where p.paga) as pagas,
           min(p.data_vencimento) filter (where not p.paga) as proxima
      from parcelas_divida p
      join dividas dd on dd.id = p.divida_id
     where dd.descricao = 'Empréstimo Santander'
     group by p.divida_id
  ) as x
 where d.id = x.divida_id;
