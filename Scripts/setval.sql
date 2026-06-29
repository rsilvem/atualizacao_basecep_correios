select setval('cep_new.localidade_id_seq', max(id)) from cep_new.localidade;
select setval('cep_new.bairro_id_seq', max(id)) from cep_new.bairro;
select setval('cep_new.endereco_id_seq', max(id)) from cep_new.endereco;
select setval('cep_new.cep_alterado_id_seq', max(id)) from cep_new.cep_alterado;
select setval('cep_new.caixa_postal_id_seq', max(id)) from cep_new.caixa_postal;
select setval('cep_new.gde_usu_unid_oper_id_seq', max(id)) from cep_new.gde_usu_unid_oper;
