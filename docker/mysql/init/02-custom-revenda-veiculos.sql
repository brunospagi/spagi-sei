USE sei;

CREATE TABLE IF NOT EXISTS bkp_revenda_tipo_procedimento AS SELECT * FROM tipo_procedimento;
CREATE TABLE IF NOT EXISTS bkp_revenda_serie AS SELECT * FROM serie;
CREATE TABLE IF NOT EXISTS bkp_revenda_cargo AS SELECT * FROM cargo;
CREATE TABLE IF NOT EXISTS bkp_revenda_unidade AS SELECT * FROM unidade;
CREATE TABLE IF NOT EXISTS bkp_revenda_tipo_procedimento_escolha AS SELECT * FROM tipo_procedimento_escolha;
CREATE TABLE IF NOT EXISTS bkp_revenda_serie_escolha AS SELECT * FROM serie_escolha;
CREATE TABLE IF NOT EXISTS bkp_revenda_tarja_assinatura AS SELECT * FROM tarja_assinatura;

UPDATE tipo_procedimento SET sin_ativo = 'N';

UPDATE tipo_procedimento SET nome='Venda: Atendimento e Negociacao', descricao='Processo para registrar atendimento, proposta comercial e negociacao de veiculo.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000101;
UPDATE tipo_procedimento SET nome='Venda: Pedido de Veiculo', descricao='Processo para formalizar pedido de compra de veiculo novo ou usado.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000102;
UPDATE tipo_procedimento SET nome='Venda: Reserva de Veiculo', descricao='Processo para reserva, sinal e acompanhamento de disponibilidade.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000103;
UPDATE tipo_procedimento SET nome='Venda: Contrato e Faturamento', descricao='Processo para contrato, nota fiscal, faturamento e entrega.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000104;
UPDATE tipo_procedimento SET nome='Compra: Avaliacao de Usado', descricao='Processo para vistoria, avaliacao e precificacao de veiculo usado.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000105;
UPDATE tipo_procedimento SET nome='Compra: Entrada de Veiculo em Estoque', descricao='Processo para recebimento, regularizacao e cadastro de veiculo em estoque.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000106;
UPDATE tipo_procedimento SET nome='Financeiro: Financiamento de Cliente', descricao='Processo para simulacao, proposta, aprovacao e contrato de financiamento.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000107;
UPDATE tipo_procedimento SET nome='Financeiro: Consorcio', descricao='Processo para proposta, acompanhamento e documentacao de consorcio.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000108;
UPDATE tipo_procedimento SET nome='Documentacao: Transferencia de Veiculo', descricao='Processo para DUT/ATPV-e, vistoria, comunicacao de venda e transferencia.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000109;
UPDATE tipo_procedimento SET nome='Documentacao: Emplacamento', descricao='Processo para emplacamento, primeiro registro e taxas.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000110;
UPDATE tipo_procedimento SET nome='Estoque: Preparacao e Vistoria', descricao='Processo para limpeza, revisao, laudo cautelar e preparacao para venda.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000111;
UPDATE tipo_procedimento SET nome='Oficina: Revisao e Garantia', descricao='Processo para OS, revisao, garantia e acompanhamento tecnico.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000112;
UPDATE tipo_procedimento SET nome='Pos-venda: Entrega Tecnica', descricao='Processo para entrega tecnica, checklist e orientacoes ao cliente.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000113;
UPDATE tipo_procedimento SET nome='Pos-venda: Reclamacao de Cliente', descricao='Processo para atendimento de reclamacao, tratativa e retorno ao cliente.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000114;
UPDATE tipo_procedimento SET nome='Administrativo: Cadastro de Cliente e Fornecedor', descricao='Processo para cadastro, atualizacao e validacao documental.', sin_ativo='S', sta_nivel_acesso_sugestao='1', sin_interno='N' WHERE id_tipo_procedimento=100000116;

DELETE FROM tipo_procedimento_escolha WHERE id_unidade IN (110000001,110000002,110000003);
INSERT INTO tipo_procedimento_escolha (id_tipo_procedimento, id_unidade) VALUES
(100000101,110000001),(100000102,110000001),(100000103,110000001),(100000104,110000001),(100000105,110000001),
(100000106,110000001),(100000107,110000001),(100000108,110000001),(100000109,110000001),(100000110,110000001),
(100000111,110000001),(100000112,110000001),(100000113,110000001),(100000114,110000001),(100000116,110000001);

UPDATE serie SET sin_ativo = 'N';

UPDATE serie SET nome='Proposta Comercial', descricao='Proposta de venda de veiculo, opcionais, condicoes e validade.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=1;
UPDATE serie SET nome='Pedido de Compra', descricao='Pedido de compra assinado pelo cliente.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=2;
UPDATE serie SET nome='Contrato de Compra e Venda', descricao='Contrato de compra e venda de veiculo.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=3;
UPDATE serie SET nome='Termo de Reserva', descricao='Termo de reserva de veiculo e sinal.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=4;
UPDATE serie SET nome='Checklist de Entrega', descricao='Checklist de entrega tecnica do veiculo.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=5;
UPDATE serie SET nome='Ficha Cadastral do Cliente', descricao='Cadastro do cliente pessoa fisica ou juridica.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=7;
UPDATE serie SET nome='Documento Pessoal', descricao='RG, CNH, CPF, contrato social ou documento equivalente.', sin_ativo='S', sta_aplicabilidade='E', sin_interno='N' WHERE id_serie=8;
UPDATE serie SET nome='Comprovante de Residencia', descricao='Comprovante de endereco do cliente.', sin_ativo='S', sta_aplicabilidade='E', sin_interno='N' WHERE id_serie=10;
UPDATE serie SET nome='Comprovante de Renda', descricao='Holerite, extrato ou comprovante para financiamento.', sin_ativo='S', sta_aplicabilidade='E', sin_interno='N' WHERE id_serie=11;
UPDATE serie SET nome='Laudo Cautelar', descricao='Laudo cautelar, vistoria ou pericia veicular.', sin_ativo='S', sta_aplicabilidade='E', sin_interno='N' WHERE id_serie=12;
UPDATE serie SET nome='CRLV / Documento do Veiculo', descricao='Documento de registro e licenciamento do veiculo.', sin_ativo='S', sta_aplicabilidade='E', sin_interno='N' WHERE id_serie=13;
UPDATE serie SET nome='ATPV-e / DUT', descricao='Autorizacao para transferencia de propriedade do veiculo.', sin_ativo='S', sta_aplicabilidade='E', sin_interno='N' WHERE id_serie=14;
UPDATE serie SET nome='Nota Fiscal', descricao='Nota fiscal de entrada, saida ou servico.', sin_ativo='S', sta_aplicabilidade='E', sin_interno='N' WHERE id_serie=15;
UPDATE serie SET nome='Recibo de Pagamento', descricao='Recibo de sinal, pagamento ou quitacao.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=16;
UPDATE serie SET nome='Simulacao de Financiamento', descricao='Simulacao, proposta ou retorno de financeira.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=27;
UPDATE serie SET nome='Contrato de Financiamento', descricao='Contrato ou cedula de credito para financiamento.', sin_ativo='S', sta_aplicabilidade='E', sin_interno='N' WHERE id_serie=28;
UPDATE serie SET nome='Ordem de Servico', descricao='Ordem de servico para oficina, revisao ou garantia.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=29;
UPDATE serie SET nome='Relatorio de Vistoria', descricao='Relatorio de vistoria, revisao ou preparacao do veiculo.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=30;
UPDATE serie SET nome='Termo de Garantia', descricao='Termo de garantia legal, contratual ou complementar.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=31;
UPDATE serie SET nome='Comunicacao ao Cliente', descricao='Comunicacao formal enviada ao cliente.', sin_ativo='S', sta_aplicabilidade='T', sin_interno='N' WHERE id_serie=32;

DROP TABLE IF EXISTS tmp_revenda_modelo;
CREATE TABLE tmp_revenda_modelo (
  id_modelo INT NOT NULL,
  id_serie INT NOT NULL,
  nome_modelo VARCHAR(50) NOT NULL,
  titulo VARCHAR(250) NOT NULL,
  corpo LONGTEXT NOT NULL,
  PRIMARY KEY (id_modelo)
);

INSERT INTO tmp_revenda_modelo (id_modelo, id_serie, nome_modelo, titulo, corpo) VALUES
(201,1,'Revenda_Proposta_Comercial','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado"><strong>Cliente:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Veiculo:</strong> [marca/modelo/versao/ano/cor/placa/chassi]</p><p class="Texto_Justificado"><strong>Valor proposto:</strong> R$ [valor]</p><p class="Texto_Justificado"><strong>Entrada / sinal:</strong> R$ [valor]</p><p class="Texto_Justificado"><strong>Condicoes comerciais:</strong> [descrever condicoes, opcionais, descontos e validade da proposta]</p><p class="Texto_Justificado"><strong>Validade:</strong> [data ou prazo]</p>'),
(202,2,'Revenda_Pedido_Compra','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado"><strong>Cliente:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Veiculo solicitado:</strong> [marca/modelo/versao/ano/cor]</p><p class="Texto_Justificado"><strong>Forma de pagamento:</strong> [a vista/financiamento/consorcio/troca]</p><p class="Texto_Justificado"><strong>Valor total:</strong> R$ [valor]</p><p class="Texto_Justificado"><strong>Observacoes do pedido:</strong> [informacoes adicionais]</p>'),
(203,3,'Revenda_Contrato_Compra_Venda','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado"><strong>Vendedor:</strong> [nome/CPF ou CNPJ]</p><p class="Texto_Justificado"><strong>Comprador:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Veiculo:</strong> [marca/modelo/ano/placa/chassi/renavam]</p><p class="Texto_Justificado"><strong>Preco e pagamento:</strong> [valor, entrada, parcelas e vencimentos]</p><p class="Texto_Justificado"><strong>Condicoes:</strong> [responsabilidades, entrega, transferencia, garantia e demais clausulas]</p>'),
(204,4,'Revenda_Termo_Reserva','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado"><strong>Cliente:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Veiculo reservado:</strong> [marca/modelo/ano/placa]</p><p class="Texto_Justificado"><strong>Valor do sinal:</strong> R$ [valor]</p><p class="Texto_Justificado"><strong>Prazo da reserva:</strong> [data/hora limite]</p><p class="Texto_Justificado"><strong>Condicoes para cancelamento:</strong> [descrever regras]</p>'),
(205,5,'Revenda_Checklist_Entrega','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado"><strong>Veiculo:</strong> [marca/modelo/ano/placa/chassi]</p><p class="Texto_Justificado"><strong>Itens conferidos:</strong> documentos, manual, chave reserva, pneus, ferramentas, combustivel, limpeza, revisao e acessorios.</p><p class="Texto_Justificado"><strong>Quilometragem na entrega:</strong> [km]</p><p class="Texto_Justificado"><strong>Observacoes:</strong> [pendencias ou ressalvas]</p>'),
(206,7,'Revenda_Ficha_Cadastral','@serie@','<p class="Texto_Justificado"><strong>Nome/Razao social:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>CPF/CNPJ:</strong> [documento]</p><p class="Texto_Justificado"><strong>Endereco:</strong> [endereco completo]</p><p class="Texto_Justificado"><strong>Telefone/e-mail:</strong> [contatos]</p><p class="Texto_Justificado"><strong>Dados profissionais ou empresariais:</strong> [informacoes]</p>'),
(207,8,'Revenda_Documento_Pessoal','@serie@','<p class="Texto_Justificado"><strong>Tipo de documento:</strong> [RG/CNH/CPF/Contrato Social/Outro]</p><p class="Texto_Justificado"><strong>Titular:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Numero:</strong> [numero]</p><p class="Texto_Justificado"><strong>Observacoes:</strong> [validade, orgao emissor ou pendencias]</p>'),
(208,10,'Revenda_Comprovante_Residencia','@serie@','<p class="Texto_Justificado"><strong>Cliente:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Endereco comprovado:</strong> [endereco]</p><p class="Texto_Justificado"><strong>Documento apresentado:</strong> [conta de consumo, fatura, contrato etc.]</p><p class="Texto_Justificado"><strong>Data de emissao:</strong> [data]</p>'),
(209,11,'Revenda_Comprovante_Renda','@serie@','<p class="Texto_Justificado"><strong>Cliente:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Documento de renda:</strong> [holerite/extrato/IR/faturamento/outro]</p><p class="Texto_Justificado"><strong>Renda informada:</strong> R$ [valor]</p><p class="Texto_Justificado"><strong>Observacoes para financiamento:</strong> [informacoes]</p>'),
(210,12,'Revenda_Laudo_Cautelar','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado"><strong>Veiculo:</strong> [marca/modelo/ano/placa/chassi]</p><p class="Texto_Justificado"><strong>Resultado:</strong> [aprovado/aprovado com apontamentos/reprovado]</p><p class="Texto_Justificado"><strong>Itens avaliados:</strong> estrutura, motor, cambio, pintura, identificadores, documentos e historico.</p><p class="Texto_Justificado"><strong>Apontamentos:</strong> [descrever]</p>'),
(211,13,'Revenda_CRLV_Documento_Veiculo','@serie@','<p class="Texto_Justificado"><strong>Veiculo:</strong> [marca/modelo/ano/placa]</p><p class="Texto_Justificado"><strong>Renavam:</strong> [numero]</p><p class="Texto_Justificado"><strong>Proprietario atual:</strong> [nome]</p><p class="Texto_Justificado"><strong>Observacoes documentais:</strong> [restricoes, gravame, debitos ou pendencias]</p>'),
(212,14,'Revenda_ATPV_DUT','@serie@','<p class="Texto_Justificado"><strong>Vendedor:</strong> [nome/CPF ou CNPJ]</p><p class="Texto_Justificado"><strong>Comprador:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Veiculo:</strong> [marca/modelo/ano/placa/chassi/renavam]</p><p class="Texto_Justificado"><strong>Valor declarado:</strong> R$ [valor]</p><p class="Texto_Justificado"><strong>Situacao:</strong> [emitido/assinado/pendente/protocolado]</p>'),
(213,15,'Revenda_Nota_Fiscal','@serie@','<p class="Texto_Justificado"><strong>Numero da nota fiscal:</strong> [numero]</p><p class="Texto_Justificado"><strong>Emitente:</strong> [empresa]</p><p class="Texto_Justificado"><strong>Destinatario:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Valor:</strong> R$ [valor]</p><p class="Texto_Justificado"><strong>Chave de acesso/observacoes:</strong> [informacoes]</p>'),
(214,16,'Revenda_Recibo_Pagamento','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado">Recebemos de <strong>@interessados_virgula_espaco@</strong> a importancia de <strong>R$ [valor]</strong>, referente a [sinal/parcela/quitacao/servico] do veiculo [marca/modelo/placa].</p><p class="Texto_Justificado"><strong>Forma de pagamento:</strong> [dinheiro/pix/cartao/transferencia/boleto]</p><p class="Texto_Justificado"><strong>Data do pagamento:</strong> [data]</p><p class="Texto_Justificado"><strong>Observacoes:</strong> [informacoes]</p>'),
(215,27,'Revenda_Simulacao_Financiamento','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado"><strong>Cliente:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Veiculo:</strong> [marca/modelo/ano/valor]</p><p class="Texto_Justificado"><strong>Entrada:</strong> R$ [valor]</p><p class="Texto_Justificado"><strong>Prazo:</strong> [quantidade] parcelas</p><p class="Texto_Justificado"><strong>Instituicao financeira:</strong> [nome]</p><p class="Texto_Justificado"><strong>Resultado/condicoes:</strong> [taxa, parcela, CET e validade]</p>'),
(216,28,'Revenda_Contrato_Financiamento','@serie@','<p class="Texto_Justificado"><strong>Cliente:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Financeira:</strong> [instituicao]</p><p class="Texto_Justificado"><strong>Veiculo:</strong> [marca/modelo/ano/placa/chassi]</p><p class="Texto_Justificado"><strong>Contrato:</strong> [numero]</p><p class="Texto_Justificado"><strong>Resumo das condicoes:</strong> [valor financiado, parcelas, vencimento e observacoes]</p>'),
(217,29,'Revenda_Ordem_Servico','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado"><strong>Veiculo:</strong> [marca/modelo/ano/placa]</p><p class="Texto_Justificado"><strong>Solicitante:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Servico solicitado:</strong> [revisao/preparacao/garantia/manutencao]</p><p class="Texto_Justificado"><strong>Diagnostico:</strong> [descrever]</p><p class="Texto_Justificado"><strong>Pecas/servicos:</strong> [listar]</p>'),
(218,30,'Revenda_Relatorio_Vistoria','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado"><strong>Veiculo:</strong> [marca/modelo/ano/placa/chassi]</p><p class="Texto_Justificado"><strong>Vistoriador:</strong> [nome]</p><p class="Texto_Justificado"><strong>Condicao geral:</strong> [descrever]</p><p class="Texto_Justificado"><strong>Itens verificados:</strong> mecanica, eletrica, funilaria, pneus, interior, documentos e acessorios.</p><p class="Texto_Justificado"><strong>Pendencias:</strong> [listar]</p>'),
(219,31,'Revenda_Termo_Garantia','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado"><strong>Cliente:</strong> @interessados_virgula_espaco@</p><p class="Texto_Justificado"><strong>Veiculo:</strong> [marca/modelo/ano/placa/chassi]</p><p class="Texto_Justificado"><strong>Prazo de garantia:</strong> [prazo]</p><p class="Texto_Justificado"><strong>Cobertura:</strong> [itens cobertos]</p><p class="Texto_Justificado"><strong>Exclusoes e condicoes:</strong> [regras de uso, manutencao e acionamento]</p>'),
(220,32,'Revenda_Comunicacao_Cliente','@serie@ nº @numeracao_serie@/@ano@','<p class="Texto_Justificado">Prezado(a) <strong>@interessados_virgula_espaco@</strong>,</p><p class="Texto_Justificado">Comunicamos que [descrever assunto da comunicacao].</p><p class="Texto_Justificado"><strong>Providencia esperada:</strong> [acao, documento ou retorno necessario]</p><p class="Texto_Justificado"><strong>Prazo:</strong> [data/prazo]</p><p class="Texto_Justificado">Permanecemos a disposicao para esclarecimentos.</p>');

INSERT INTO modelo (id_modelo, nome, sin_ativo)
SELECT id_modelo, nome_modelo, 'S' FROM tmp_revenda_modelo
ON DUPLICATE KEY UPDATE nome=VALUES(nome), sin_ativo='S';

INSERT INTO seq_modelo (id, campo)
SELECT id_modelo, NULL FROM tmp_revenda_modelo m
WHERE NOT EXISTS (SELECT 1 FROM seq_modelo s WHERE s.id=m.id_modelo);

INSERT INTO secao_modelo (id_secao_modelo, id_modelo, nome, conteudo, ordem, sin_somente_leitura, sin_assinatura, sin_principal, sin_dinamica, sin_cabecalho, sin_rodape, sin_html, sin_ativo)
SELECT id_modelo*10+1, id_modelo, 'Cabecalho', '<div align="center"><p style="margin:0;font-family:Calibri;font-size:11pt;"><strong>SPAGI SISTEMAS</strong><br />Revenda de Veiculos<br />@sigla_unidade@</p></div>', 0, 'S','N','N','S','S','N','S','S' FROM tmp_revenda_modelo
UNION ALL
SELECT id_modelo*10+2, id_modelo, 'Titulo do Documento', titulo, 10, 'S','N','N','S','N','N','S','S' FROM tmp_revenda_modelo
UNION ALL
SELECT id_modelo*10+3, id_modelo, 'Dados do Processo', '<p class="Texto_Justificado"><strong>Processo:</strong> @processo@</p><p class="Texto_Justificado"><strong>Interessado(s):</strong> @interessados_virgula_espaco@</p>', 20, 'S','N','N','S','N','N','S','S' FROM tmp_revenda_modelo
UNION ALL
SELECT id_modelo*10+4, id_modelo, 'Corpo do Texto', corpo, 30, 'N','N','S','N','N','N','S','S' FROM tmp_revenda_modelo
UNION ALL
SELECT id_modelo*10+5, id_modelo, 'Assinatura', NULL, 40, 'N','S','N','N','N','N','N','S' FROM tmp_revenda_modelo
UNION ALL
SELECT id_modelo*10+6, id_modelo, 'Rodape', '<hr style="border:none;padding:0;margin:5px 2px 0 2px;border-top:medium double #333" /><table border="0" cellpadding="2" cellspacing="0" width="100%"><tr><td align="left" style="font-family:Calibri;font-size:9pt;border:0;" width="50%"><strong>Referencia:</strong> Processo nº @processo@</td><td align="right" style="font-family:Calibri;font-size:9pt;border:0;" width="50%">Documento SEI nº @documento@</td></tr></table>', 1000, 'S','N','N','S','N','S','S','S' FROM tmp_revenda_modelo
ON DUPLICATE KEY UPDATE
  id_modelo=VALUES(id_modelo),
  nome=VALUES(nome),
  conteudo=VALUES(conteudo),
  ordem=VALUES(ordem),
  sin_somente_leitura=VALUES(sin_somente_leitura),
  sin_assinatura=VALUES(sin_assinatura),
  sin_principal=VALUES(sin_principal),
  sin_dinamica=VALUES(sin_dinamica),
  sin_cabecalho=VALUES(sin_cabecalho),
  sin_rodape=VALUES(sin_rodape),
  sin_html=VALUES(sin_html),
  sin_ativo=VALUES(sin_ativo);

INSERT INTO seq_secao_modelo (id, campo)
SELECT id_secao_modelo, NULL FROM secao_modelo sm
INNER JOIN tmp_revenda_modelo m ON m.id_modelo=sm.id_modelo
WHERE 1=1
  AND NOT EXISTS (SELECT 1 FROM seq_secao_modelo s WHERE s.id=sm.id_secao_modelo);

UPDATE serie s
INNER JOIN tmp_revenda_modelo m ON m.id_serie=s.id_serie
SET s.id_modelo=m.id_modelo;

DROP TABLE IF EXISTS tmp_revenda_modelo;

DELETE FROM serie_escolha WHERE id_unidade IN (110000001,110000002,110000003);
INSERT INTO serie_escolha (id_serie, id_unidade) VALUES
(1,110000001),(2,110000001),(3,110000001),(4,110000001),(5,110000001),(7,110000001),(8,110000001),(10,110000001),
(11,110000001),(12,110000001),(13,110000001),(14,110000001),(15,110000001),(16,110000001),(27,110000001),
(28,110000001),(29,110000001),(30,110000001),(31,110000001),(32,110000001);

UPDATE cargo SET sin_ativo = 'N';
UPDATE cargo SET expressao='Diretor da Revenda', sin_ativo='S' WHERE id_cargo=1;
UPDATE cargo SET expressao='Gerente Geral', sin_ativo='S' WHERE id_cargo=2;
UPDATE cargo SET expressao='Gerente Comercial', sin_ativo='S' WHERE id_cargo=3;
UPDATE cargo SET expressao='Consultor de Vendas', sin_ativo='S' WHERE id_cargo=4;
UPDATE cargo SET expressao='Vendedor de Veiculos', sin_ativo='S' WHERE id_cargo=5;
UPDATE cargo SET expressao='Analista Financeiro', sin_ativo='S' WHERE id_cargo=6;
UPDATE cargo SET expressao='Despachante Documentalista', sin_ativo='S' WHERE id_cargo=7;
UPDATE cargo SET expressao='Avaliador de Veiculos', sin_ativo='S' WHERE id_cargo=8;
UPDATE cargo SET expressao='Coordenador de Estoque', sin_ativo='S' WHERE id_cargo=9;
UPDATE cargo SET expressao='Supervisor de Pos-venda', sin_ativo='S' WHERE id_cargo=10;
UPDATE cargo SET expressao='Consultor Tecnico', sin_ativo='S' WHERE id_cargo=11;
UPDATE cargo SET expressao='Assistente Administrativo', sin_ativo='S' WHERE id_cargo=12;

UPDATE unidade SET sigla='VENDAS', descricao='Departamento Comercial e Vendas', idx_unidade='VENDAS Departamento Comercial e Vendas' WHERE id_unidade=110000001;
UPDATE unidade SET sigla='FIN-DOC', descricao='Financeiro e Documentacao', idx_unidade='FIN-DOC Financeiro e Documentacao' WHERE id_unidade=110000002;
UPDATE unidade SET sigla='ESTOQUE', descricao='Estoque, Vistoria e Pos-venda', idx_unidade='ESTOQUE Vistoria Pos-venda' WHERE id_unidade=110000003;

UPDATE tarja_assinatura
SET texto='<hr style="margin: 0 0 4px 0;" /><table><tr><td>@logo_assinatura@</td><td><p style="margin:0;text-align:left;font-size:11pt;font-family:Calibri;">Documento assinado eletronicamente por <b>@nome_assinante@</b>, <b>@tratamento_assinante@</b>, em @data_assinatura@, as @hora_assinatura@, para fins de gestao interna da revenda de veiculos.</p></td></tr></table>'
WHERE id_tarja_assinatura IN (1,2,5);

UPDATE orgao
SET sigla='SPAGI',
    descricao='SPAGI SISTEMAS',
    idx_orgao='SPAGI SPAGI SISTEMAS'
WHERE id_orgao=0;

SET @id_bruno := COALESCE(
  (SELECT id_usuario FROM sip.usuario WHERE sigla='bruno' ORDER BY id_usuario LIMIT 1),
  (SELECT id_usuario FROM sei.usuario WHERE sigla='bruno' ORDER BY id_usuario LIMIT 1),
  (
    SELECT GREATEST(
      190000001,
      COALESCE((SELECT MAX(id_usuario) FROM sip.usuario), 0) + 1,
      COALESCE((SELECT MAX(id_usuario) FROM sei.usuario), 0) + 1
    )
  )
);

INSERT INTO contato (
  id_contato, id_cargo, nome, matricula_oab, cpf, matricula, email, sitio_internet,
  endereco, bairro, cep, observacao, idx_contato, dta_nascimento, sin_ativo, cnpj,
  sigla, id_unidade_cadastro, id_usuario_cadastro, dth_cadastro, rg, orgao_expedidor,
  complemento, sta_natureza, sin_endereco_associado, telefone_fixo, telefone_celular,
  id_cidade, id_uf, id_pais, id_contato_associado, sta_genero, id_tipo_contato
) VALUES (
  @id_bruno, 1, 'Bruno Gabriel', NULL, NULL, NULL, NULL, NULL,
  NULL, NULL, NULL, 'Usuario administrador inicial da revenda.', 'Bruno Gabriel bruno', NULL, 'S', NULL,
  'bruno', 110000001, 100000001, NOW(), NULL, NULL,
  NULL, 'F', 'N', NULL, NULL,
  NULL, NULL, NULL, 0, NULL, 1
)
ON DUPLICATE KEY UPDATE
  id_cargo=VALUES(id_cargo),
  nome=VALUES(nome),
  observacao=VALUES(observacao),
  idx_contato=VALUES(idx_contato),
  sin_ativo='S',
  sigla=VALUES(sigla),
  id_unidade_cadastro=VALUES(id_unidade_cadastro),
  id_usuario_cadastro=VALUES(id_usuario_cadastro),
  sta_natureza=VALUES(sta_natureza),
  sin_endereco_associado=VALUES(sin_endereco_associado),
  id_tipo_contato=VALUES(id_tipo_contato);

INSERT INTO seq_contato (id, campo)
SELECT @id_bruno, NULL
WHERE NOT EXISTS (SELECT 1 FROM seq_contato WHERE id=@id_bruno);

INSERT INTO usuario (id_usuario, sin_ativo, sigla, nome, id_contato, id_orgao, idx_usuario, sta_tipo, senha, sin_acessibilidade, id_origem)
VALUES (@id_bruno, 'S', 'bruno', 'Bruno Gabriel', @id_bruno, 0, 'Bruno Gabriel bruno', '0', NULL, 'N', NULL)
ON DUPLICATE KEY UPDATE
  sin_ativo='S',
  sigla='bruno',
  nome='Bruno Gabriel',
  id_contato=@id_bruno,
  id_orgao=0,
  idx_usuario='Bruno Gabriel bruno',
  sta_tipo='0',
  senha=NULL,
  sin_acessibilidade='N',
  id_origem=NULL;

INSERT INTO infra_dado_usuario (id_usuario, nome, valor)
VALUES
  (@id_bruno, 'INFRA_UNIDADE_ATUAL', '110000001'),
  (@id_bruno, 'ASSINATURA_CARGO_FUNCAO_110000001', 'Diretor da Revenda')
ON DUPLICATE KEY UPDATE valor=VALUES(valor);

USE sip;

UPDATE orgao
SET sigla='SPAGI',
    descricao='SPAGI SISTEMAS',
    sin_autenticar='N',
    sin_ativo='S'
WHERE id_orgao=0;

UPDATE unidade u
LEFT JOIN unidade existente ON existente.id_orgao=0 AND existente.sigla='VENDAS' AND existente.id_unidade<>u.id_unidade
SET u.sigla=IF(existente.id_unidade IS NULL, 'VENDAS', u.sigla),
    u.descricao=IF(existente.id_unidade IS NULL, 'Departamento Comercial e Vendas', u.descricao)
WHERE u.id_unidade=110000001;

UPDATE unidade u
LEFT JOIN unidade existente ON existente.id_orgao=0 AND existente.sigla='FIN-DOC' AND existente.id_unidade<>u.id_unidade
SET u.sigla=IF(existente.id_unidade IS NULL, 'FIN-DOC', u.sigla),
    u.descricao=IF(existente.id_unidade IS NULL, 'Financeiro e Documentacao', u.descricao)
WHERE u.id_unidade=110000002;

UPDATE unidade u
LEFT JOIN unidade existente ON existente.id_orgao=0 AND existente.sigla='ESTOQUE' AND existente.id_unidade<>u.id_unidade
SET u.sigla=IF(existente.id_unidade IS NULL, 'ESTOQUE', u.sigla),
    u.descricao=IF(existente.id_unidade IS NULL, 'Estoque, Vistoria e Pos-venda', u.descricao)
WHERE u.id_unidade=110000003;

INSERT INTO usuario (id_usuario, id_orgao, sigla, nome, sin_ativo, id_origem)
VALUES (@id_bruno, 0, 'bruno', 'Bruno Gabriel', 'S', NULL)
ON DUPLICATE KEY UPDATE
  id_orgao=0,
  sigla='bruno',
  nome='Bruno Gabriel',
  sin_ativo='S',
  id_origem=NULL;

INSERT INTO permissao (id_perfil, id_sistema, id_usuario, id_unidade, id_tipo_permissao, dta_inicio, dta_fim, sin_subunidades)
SELECT p.id_perfil, p.id_sistema, @id_bruno, 110000000, 1, '2014-01-06 00:00:00', NULL, 'S'
FROM perfil p
WHERE p.sin_ativo='S'
  AND NOT EXISTS (
    SELECT 1
    FROM permissao pe
    WHERE pe.id_perfil=p.id_perfil
      AND pe.id_sistema=p.id_sistema
      AND pe.id_usuario=@id_bruno
      AND pe.id_unidade=110000000
  );

UPDATE permissao
SET dta_inicio='2014-01-06 00:00:00',
    dta_fim=NULL,
    sin_subunidades='S'
WHERE id_usuario=@id_bruno;
