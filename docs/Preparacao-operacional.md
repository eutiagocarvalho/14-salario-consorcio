# 14º Salário Consórcio — preparação operacional

**Minuta técnica e de governança; não constitui contrato assinado, parecer jurídico nem autorização para operações financeiras.** A aplicação atual permanece demonstrativa. Não inserir dados pessoais, chaves, comprovantes ou dinheiro real.

## Regras propostas
- Grupo fechado, somente por convite; participantes a definir.
- Ciclo 10/01/2027 a 10/12/2027, vencimento dia 10.
- 12 contribuições: R$ 300, 310, 320, 330, 340, 350, 360, 370, 380, 390, 400 e 410; total R$ 4.260 por pessoa.
- Reserva pretendida de 20%; distribuição igualitária condicionada à apuração de obrigações, perdas e regras acordadas.
- Pagamentos automáticos via conta Asaas independente, sujeitos à homologação e aceitação da atividade.
- Multa percentual não definida e desativada.
- Empréstimos: somente simulador. Condições reais, limite, taxa, método de capitalização e prazo dependem de enquadramento jurídico.

## Minuta de adesão (itens a preencher antes de uso)
Identificação das partes, responsável pelo grupo e pela custódia, número de membros, calendário, contribuições, regras de entrada/saída, desistência, inadimplência, perdas, reserva, liquidação e contestação. Definir responsabilidade, governança e prestação de contas; não prometer lucro ou devolução garantida. Registrar versão, aceite informado, data e acesso à via do termo.

## Privacidade e segurança
Definir controlador e canal de atendimento; inventariar dados, finalidade, base legal, operadores, transferência internacional e prazos de retenção; limitar dados e acessos; implementar autenticação reforçada, recuperação segura, revogação, incidentes, backup/restauração e exercício de direitos. Não colocar dados de participantes ou credenciais no repositório, conversa ou exportações públicas. Revisar a exposição de totais agregados em grupos pequenos.

## Asaas: somente Sandbox nesta versão
1. Criar conta Sandbox separada em https://sandbox.asaas.com/; confirmar com o provedor a atividade antes de produção.
2. Criar credencial exclusiva com permissão FINANCIAL_TRANSACTION:READ para o teste inicial.
3. Configurar secret ASAAS_SANDBOX_KEY no Worker 14-salario-consorcio-beta diretamente no painel Cloudflare. Não colar em chats, GitHub ou código.
4. Administrador > Integração > Testar conexão. O endpoint consulta somente https://api-sandbox.asaas.com/v3/finance/balance, descarta o corpo e indica sucesso ou falha. Não cria cobranças.
5. Próxima fase: homologar identificação de cobrança, verificação de webhook autenticado, idempotência de eventos e de lançamentos, validação de valor e competência, conciliação, estorno, pagamentos parciais e divergências. Testar em banco separado, sem importar dados fictícios.
6. Produção: ambiente e credencial independentes, aprovação do Asaas, validação jurídica do modelo e auditoria de privacidade/segurança. Nenhuma operação real está habilitada nesta versão.

## Referências
- https://docs.asaas.com/docs/sandbox
- https://docs.asaas.com/reference/recuperar-saldo-da-conta
- https://docs.asaas.com/docs/como-implementar-idempotencia-em-webhooks
- https://www.planalto.gov.br/ccivil_03/leis/l4595.htm
- https://www.planalto.gov.br/ccivil_03/_ato2023-2026/2024/lei/l14905.htm
- https://www.gov.br/anpd/pt-br/centrais-de-conteudo/materiais-educativos-e-publicacoes/guia-orientativo-sobre-seguranca-da-informacao-para-agentes-de-tratamento-de-pequeno-porte
